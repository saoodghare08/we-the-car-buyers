import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import dotenv from "dotenv";
import {
  REMOVED_BLOG_SLUGS,
  sanitizeBlogRecord,
} from "../src/lib/contentSanitizer.js";
import { runDamagedNonRunnerDbCleanup } from "../src/lib/migrations/removeDamagedNonRunnerContent.js";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const ROOT_DIR = path.resolve(__dirname, "..");

dotenv.config({ path: path.join(ROOT_DIR, ".env.local"), quiet: true });
dotenv.config({ path: path.join(ROOT_DIR, ".env"), quiet: true });

function sqlEscape(str) {
  return `'${String(str ?? "")
    .replaceAll("\\", "\\\\")
    .replaceAll("'", "\\'")
    .replaceAll("\r", "\\r")
    .replaceAll("\n", "\\n")}'`;
}

function unescapeSqlLiteral(lit) {
  // Strip outer single quotes and unescape MySQL string escapes
  const inner = lit.slice(1, -1);
  let out = "";
  for (let i = 0; i < inner.length; i += 1) {
    const ch = inner[i];
    if (ch === "\\" && i + 1 < inner.length) {
      const next = inner[i + 1];
      if (next === "n") out += "\n";
      else if (next === "r") out += "\r";
      else if (next === "t") out += "\t";
      else if (next === "0") out += "\0";
      else out += next;
      i += 1;
    } else if (ch === "'" && inner[i + 1] === "'") {
      out += "'";
      i += 1;
    } else {
      out += ch;
    }
  }
  return out;
}

function parseSqlLiterals(valuesSection) {
  const literals = [];
  let i = 0;
  const len = valuesSection.length;

  while (i < len) {
    while (i < len && /[\s,]/.test(valuesSection[i])) i += 1;
    if (i >= len || valuesSection[i] === ")") break;

    if (valuesSection[i] === "'") {
      const start = i;
      i += 1;
      while (i < len) {
        if (valuesSection[i] === "\\") {
          i += 2;
        } else if (valuesSection[i] === "'" && valuesSection[i + 1] === "'") {
          i += 2;
        } else if (valuesSection[i] === "'") {
          i += 1;
          break;
        } else {
          i += 1;
        }
      }
      literals.push({
        type: "string",
        raw: valuesSection.slice(start, i),
        value: unescapeSqlLiteral(valuesSection.slice(start, i)),
      });
    } else {
      const start = i;
      while (i < len && !/[,\s)]/.test(valuesSection[i])) i += 1;
      literals.push({
        type: "raw",
        raw: valuesSection.slice(start, i),
        value: valuesSection.slice(start, i),
      });
    }
  }

  return literals;
}

function syncSqlFiles() {
  const blogsSqlPath = path.join(
    ROOT_DIR,
    "database",
    "wp-imports",
    "01_blogs.sql"
  );
  const patchSqlPath = path.join(
    ROOT_DIR,
    "database",
    "remove_damaged_non_runner.sql"
  );

  const rawSql = fs.readFileSync(blogsSqlPath, "utf8");
  const parts = rawSql.split(/(?=INSERT INTO `wtcb_blog_posts`)/);
  const header = parts[0];
  const blocks = parts.slice(1);

  const keptBlocks = [];
  const patchUpdates = [];
  let removedCount = 0;
  let updatedCount = 0;

  for (const block of blocks) {
    const valuesIdx = block.indexOf(") VALUES (");
    const onDupIdx = block.lastIndexOf(") ON DUPLICATE KEY UPDATE");
    if (valuesIdx < 0 || onDupIdx < 0) {
      keptBlocks.push(block);
      continue;
    }

    const prefixPart = block.slice(0, valuesIdx + ") VALUES (".length);
    const valuesBody = block.slice(valuesIdx + ") VALUES (".length, onDupIdx);
    const suffixPart = block.slice(onDupIdx);

    const cols = parseSqlLiterals(valuesBody);
    // Columns: 0=slug, 1=title, 2=category, 3=read_time, 4=cover_image,
    // 5=excerpt, 6=sections_json, 7=meta_title, 8=meta_description,
    // 9=status, 10=display_date, 11=published_at, 12=created_at
    if (cols.length < 13) {
      keptBlocks.push(block);
      continue;
    }

    const slug = cols[0].value;
    if (REMOVED_BLOG_SLUGS.includes(slug)) {
      removedCount += 1;
      continue;
    }

    const origSections = JSON.parse(cols[6].value);
    const sanitized = sanitizeBlogRecord({
      title: cols[1].value,
      excerpt: cols[5].value,
      sections: origSections,
      metaTitle: cols[7].value,
      metaDescription: cols[8].value,
    });

    const nextSectionsJson = JSON.stringify(sanitized.sections);
    const changed =
      sanitized.title !== cols[1].value ||
      sanitized.excerpt !== cols[5].value ||
      nextSectionsJson !== cols[6].value ||
      sanitized.metaTitle !== cols[7].value ||
      sanitized.metaDescription !== cols[8].value;

    if (changed) {
      updatedCount += 1;
      patchUpdates.push({
        slug,
        title: sanitized.title,
        excerpt: sanitized.excerpt,
        sectionsJson: nextSectionsJson,
        metaTitle: sanitized.metaTitle,
        metaDescription: sanitized.metaDescription,
      });

      const rebuiltValues =
        `\n  ${sqlEscape(slug)}, ${sqlEscape(sanitized.title)}, ${sqlEscape(cols[2].value)}, ${sqlEscape(cols[3].value)}, ${sqlEscape(cols[4].value)},\n` +
        `  ${sqlEscape(sanitized.excerpt)}, ${sqlEscape(nextSectionsJson)}, ${sqlEscape(sanitized.metaTitle)}, ${sqlEscape(sanitized.metaDescription)},\n` +
        `  ${sqlEscape(cols[9].value)}, ${sqlEscape(cols[10].value)}, ${sqlEscape(cols[11].value)}, ${sqlEscape(cols[12].value)}\n`;

      keptBlocks.push(`${prefixPart}${rebuiltValues}${suffixPart}`);
    } else {
      keptBlocks.push(block);
    }
  }

  fs.writeFileSync(blogsSqlPath, header + keptBlocks.join(""), "utf8");
  console.log(
    `Updated 01_blogs.sql: removed ${removedCount} non-runner blog(s), sanitized ${updatedCount} blog(s).`
  );

  // Build standalone live phpMyAdmin SQL cleanup script
  const patchLines = [
    "-- ============================================================================",
    "-- WE THE CAR BUYERS — REMOVE DAMAGED & NON-RUNNER CAR MENTIONS",
    "-- Safe, idempotent SQL migration for live MySQL / phpMyAdmin (`wtcb_*` tables)",
    "-- ============================================================================",
    "",
    "SET NAMES utf8mb4;",
    "",
    "-- 1. Delete non-runner / damaged car FAQs",
    "DELETE FROM `wtcb_faqs`",
    "WHERE `legacy_key` = 'wp-faq-non-runner'",
    "   OR LOWER(`question`) LIKE '%non-runner%'",
    "   OR LOWER(`question`) LIKE '%non-running%'",
    "   OR LOWER(`question`) LIKE '%damaged%';",
    "",
    "-- 2. Update FAQ answers that previously referenced damaged/non-running vehicles",
    "UPDATE `wtcb_faqs`",
    `SET \`answer\` = ${sqlEscape("We specialize in 2018–2026 GCC-spec vehicles in good working condition, while also evaluating imported specification cars, bank-financed vehicles, and corporate fleet cars upon inspection.")}`,
    "WHERE `legacy_key` = 'faq-sell-2'",
    "   OR LOWER(`question`) = 'do you buy all types of cars?';",
    "",
    "UPDATE `wtcb_faqs`",
    `SET \`answer\` = ${sqlEscape("While we buy well-kept cars across many makes and body styles, we specialize in 2020 and newer GCC-spec SUVs, luxury European vehicles, Japanese 4x4s, electric cars, and popular modern Chinese brands including Jetour, Geely, BYD, MG, Changan, and Haval.")}`,
    "WHERE `legacy_key` = 'faq-home-4'",
    "   OR LOWER(`question`) = 'what types of cars do we the car buyers purchase?';",
    "",
    "-- 3. Remove dedicated non-runner blog post",
    `DELETE FROM \`wtcb_blog_posts\` WHERE \`slug\` IN (${REMOVED_BLOG_SLUGS.map(sqlEscape).join(", ")});`,
    "",
    "-- 4. Update blog articles to remove damaged / non-runner buying claims",
  ];

  for (const u of patchUpdates) {
    patchLines.push(
      "UPDATE `wtcb_blog_posts` SET",
      `  \`title\` = ${sqlEscape(u.title)},`,
      `  \`excerpt\` = ${sqlEscape(u.excerpt)},`,
      `  \`sections_json\` = ${sqlEscape(u.sectionsJson)},`,
      `  \`meta_title\` = ${sqlEscape(u.metaTitle)},`,
      `  \`meta_description\` = ${sqlEscape(u.metaDescription)}`,
      `WHERE \`slug\` = ${sqlEscape(u.slug)};`,
      ""
    );
  }

  fs.writeFileSync(patchSqlPath, patchLines.join("\n"), "utf8");
  console.log(`Generated standalone live SQL patch: ${patchSqlPath}`);
}

async function main() {
  if (process.argv.includes("--sync-sql")) {
    syncSqlFiles();
  }

  try {
    const res = await runDamagedNonRunnerDbCleanup({ force: true });
    if (res.skipped) {
      console.log(`Database cleanup skipped (${res.reason}).`);
    } else {
      console.log(
        `Live database cleanup completed: deletedFaqs=${res.deletedFaqs}, updatedFaqs=${res.updatedFaqs}, deletedBlogs=${res.deletedBlogs}, updatedBlogs=${res.updatedBlogs}`
      );
    }
  } catch (err) {
    console.warn(
      `Local MySQL not reachable right now (${err?.code || err?.message}) — automatic migration will execute on server startup once connected to MySQL.`
    );
  } finally {
    if (globalThis.__wtcbMysqlPool) {
      await globalThis.__wtcbMysqlPool.end().catch(() => {});
    }
  }
}

main();
