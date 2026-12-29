import { getPool, isDbConfigured, tableName } from "../db.js";
import { invalidateCacheTag } from "../cache.js";
import { safeJsonParse } from "../slugify.js";
import {
  REMOVED_BLOG_SLUGS,
  sanitizeBlogRecord,
  sanitizeTextString,
} from "../contentSanitizer.js";

const MIGRATION_SETTING_KEY = "migration_remove_damaged_non_runner_v1";

const UPDATED_SELL_TYPES_ANSWER =
  "We specialize in 2018–2026 GCC-spec vehicles in good working condition, while also evaluating imported specification cars, bank-financed vehicles, and corporate fleet cars upon inspection.";

const UPDATED_HOME_TYPES_ANSWER =
  "While we buy well-kept cars across many makes and body styles, we specialize in 2020 and newer GCC-spec SUVs, luxury European vehicles, Japanese 4x4s, electric cars, and popular modern Chinese brands including Jetour, Geely, BYD, MG, Changan, and Haval.";

let startupMigrationTriggered = false;

export async function runDamagedNonRunnerDbCleanup({ force = false } = {}) {
  if (!isDbConfigured()) {
    return { skipped: true, reason: "DB_NOT_CONFIGURED" };
  }

  const pool = getPool();

  if (!force) {
    const [flagRows] = await pool.execute(
      `SELECT \`setting_value_json\` FROM ${tableName("site_settings")}
       WHERE \`setting_key\` = ? LIMIT 1`,
      [MIGRATION_SETTING_KEY]
    );
    if (flagRows.length > 0) {
      return { skipped: true, reason: "ALREADY_APPLIED" };
    }
  }

  // 1. Delete non-runner / damaged car FAQs
  const [delFaqRes] = await pool.execute(
    `DELETE FROM ${tableName("faqs")}
     WHERE \`legacy_key\` = 'wp-faq-non-runner'
        OR LOWER(\`question\`) LIKE '%non-runner%'
        OR LOWER(\`question\`) LIKE '%non-running%'
        OR LOWER(\`question\`) LIKE '%damaged%'`
  );

  // 2. Update any remaining FAQs that still mention damaged/non-running vehicles or "many makes and conditions"
  const [faqRows] = await pool.execute(
    `SELECT \`id\`, \`legacy_key\`, \`question\`, \`answer\` FROM ${tableName("faqs")}`
  );
  let updatedFaqs = 0;

  for (const row of faqRows) {
    const qLower = String(row.question || "").trim().toLowerCase();
    let nextAnswer = String(row.answer || "");

    if (
      row.legacy_key === "faq-sell-2" ||
      qLower === "do you buy all types of cars?"
    ) {
      if (
        /damaged|non-?runn/i.test(nextAnswer)
      ) {
        nextAnswer = UPDATED_SELL_TYPES_ANSWER;
      }
    } else if (
      row.legacy_key === "faq-home-4" ||
      qLower === "what types of cars do we the car buyers purchase?"
    ) {
      if (/makes and conditions/i.test(nextAnswer)) {
        nextAnswer = UPDATED_HOME_TYPES_ANSWER;
      }
    } else if (/damaged|non-?runn|non-?functional/i.test(nextAnswer)) {
      nextAnswer = sanitizeTextString(nextAnswer)
        .replace(/,?\s*(?:and\s+)?damaged\s+or\s+non-?running\s+vehicles?/gi, "")
        .replace(/,?\s*damaged,?\s*or\s+a?\s*non-?runners?/gi, "");
    }

    if (nextAnswer !== row.answer) {
      await pool.execute(
        `UPDATE ${tableName("faqs")} SET \`answer\` = ? WHERE \`id\` = ?`,
        [nextAnswer, row.id]
      );
      updatedFaqs += 1;
    }
  }

  // 3. Delete dedicated non-runner blog article(s)
  let deletedBlogs = 0;
  if (REMOVED_BLOG_SLUGS.length > 0) {
    const placeholders = REMOVED_BLOG_SLUGS.map(() => "?").join(", ");
    const [delBlogRes] = await pool.execute(
      `DELETE FROM ${tableName("blog_posts")} WHERE \`slug\` IN (${placeholders})`,
      REMOVED_BLOG_SLUGS
    );
    deletedBlogs = delBlogRes.affectedRows || 0;
  }

  // 4. Sanitize all remaining blog articles in `wtcb_blog_posts`
  const [blogRows] = await pool.execute(
    `SELECT \`id\`, \`slug\`, \`title\`, \`excerpt\`, \`sections_json\`, \`meta_title\`, \`meta_description\`
     FROM ${tableName("blog_posts")}`
  );
  let updatedBlogs = 0;

  for (const row of blogRows) {
    const rawSections = safeJsonParse(row.sections_json, []);
    const sanitized = sanitizeBlogRecord({
      title: row.title || "",
      excerpt: row.excerpt || "",
      sections: rawSections,
      metaTitle: row.meta_title || "",
      metaDescription: row.meta_description || "",
    });

    const nextSectionsJson = JSON.stringify(sanitized.sections);
    if (
      sanitized.title !== (row.title || "") ||
      sanitized.excerpt !== (row.excerpt || "") ||
      nextSectionsJson !== (row.sections_json || "") ||
      sanitized.metaTitle !== (row.meta_title || "") ||
      sanitized.metaDescription !== (row.meta_description || "")
    ) {
      await pool.execute(
        `UPDATE ${tableName("blog_posts")}
         SET \`title\` = ?, \`excerpt\` = ?, \`sections_json\` = ?, \`meta_title\` = ?, \`meta_description\` = ?
         WHERE \`id\` = ?`,
        [
          sanitized.title,
          sanitized.excerpt,
          nextSectionsJson,
          sanitized.metaTitle,
          sanitized.metaDescription,
          row.id,
        ]
      );
      updatedBlogs += 1;
    }
  }

  // 5. Record migration completion flag & invalidate caches
  await pool.execute(
    `INSERT INTO ${tableName("site_settings")} (\`setting_key\`, \`setting_value_json\`)
     VALUES (?, ?)
     ON DUPLICATE KEY UPDATE \`setting_value_json\` = VALUES(\`setting_value_json\`)`,
    [
      MIGRATION_SETTING_KEY,
      JSON.stringify({
        appliedAt: new Date().toISOString(),
        deletedFaqs: delFaqRes.affectedRows || 0,
        updatedFaqs,
        deletedBlogs,
        updatedBlogs,
      }),
    ]
  );

  invalidateCacheTag("faqs");
  invalidateCacheTag("blogs");
  invalidateCacheTag("dashboard");

  return {
    skipped: false,
    deletedFaqs: delFaqRes.affectedRows || 0,
    updatedFaqs,
    deletedBlogs,
    updatedBlogs,
  };
}

export function triggerDamagedNonRunnerCleanupOnce() {
  if (startupMigrationTriggered || !isDbConfigured()) return;
  startupMigrationTriggered = true;

  runDamagedNonRunnerDbCleanup()
    .then((res) => {
      if (!res.skipped) {
        console.log(
          `[WTCB Content Migration] Removed damaged/non-runner mentions from live DB (deletedFaqs=${res.deletedFaqs}, updatedFaqs=${res.updatedFaqs}, deletedBlogs=${res.deletedBlogs}, updatedBlogs=${res.updatedBlogs})`
        );
      }
    })
    .catch((err) => {
      // Non-fatal on startup if DB is temporarily unreachable
      startupMigrationTriggered = false;
      console.warn(
        "[WTCB Content Migration] Deferred DB cleanup until next DB connection:",
        err?.message || err
      );
    });
}
