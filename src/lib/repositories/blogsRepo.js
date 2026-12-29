import { getPool, tableName, withDbFallback } from "../db.js";
import { getOrSetCache, invalidateCacheTag } from "../cache.js";
import {
  slugifyText,
  formatDisplayDate,
  estimateReadTime,
  safeJsonParse,
} from "../slugify.js";
import { BLOG_POSTS } from "../../data/sitePagesData.js";
import {
  REMOVED_BLOG_SLUGS,
  sanitizeBlogRecord,
} from "../contentSanitizer.js";

const VALID_STATUSES = ["draft", "published"];

function mapBlogRowToModel(row) {
  if (!row) return null;
  if (REMOVED_BLOG_SLUGS.includes(row.slug)) return null;
  const rawSections = safeJsonParse(row.sections_json, []);
  const sanitized = sanitizeBlogRecord({
    title: row.title,
    excerpt: row.excerpt || "",
    sections: Array.isArray(rawSections) ? rawSections : [],
    metaTitle: row.meta_title || `${row.title} | We The Car Buyers`,
    metaDescription: row.meta_description || row.excerpt || "",
  });
  return {
    id: Number(row.id),
    slug: row.slug,
    title: sanitized.title,
    date:
      row.display_date ||
      (row.published_at ? formatDisplayDate(row.published_at) : ""),
    readTime:
      row.read_time || estimateReadTime(sanitized.sections, sanitized.excerpt),
    category: row.category || "UAE Market Insights",
    image: row.cover_image || "/images/hero-banner.jpg",
    excerpt: sanitized.excerpt,
    sections: sanitized.sections,
    metaTitle: sanitized.metaTitle,
    metaDescription: sanitized.metaDescription,
    status: row.status || "published",
    publishedAt: row.published_at || null,
    createdAt: row.created_at || null,
    updatedAt: row.updated_at || null,
  };
}

function mapFallbackBlog(post, index) {
  return {
    ...post,
    id: index + 1,
    metaTitle: `${post.title} | We The Car Buyers`,
    metaDescription: post.excerpt || "",
    status: "published",
  };
}

async function ensureUniqueBlogSlug(pool, desiredSlug, excludeId = null) {
  const base = slugifyText(desiredSlug) || `article-${Date.now()}`;
  let candidate = base;
  let suffix = 2;

  while (true) {
    const query = excludeId
      ? `SELECT \`id\` FROM ${tableName("blog_posts")} WHERE \`slug\` = ? AND \`id\` != ? LIMIT 1`
      : `SELECT \`id\` FROM ${tableName("blog_posts")} WHERE \`slug\` = ? LIMIT 1`;
    const params = excludeId ? [candidate, Number(excludeId)] : [candidate];
    const [rows] = await pool.execute(query, params);
    if (rows.length === 0) return candidate;
    candidate = `${base.slice(0, 170)}-${suffix}`;
    suffix += 1;
  }
}

function normalizeBlogWritePayload(payload = {}) {
  const title = String(payload.title || "").trim();
  if (!title) {
    throw new Error("Blog article title is required.");
  }

  const sections = Array.isArray(payload.sections)
    ? payload.sections
        .map((sec) => ({
          heading: String(sec?.heading || "").trim(),
          body: String(sec?.body || "").trim(),
        }))
        .filter((sec) => sec.heading || sec.body)
    : [];

  const excerpt = String(payload.excerpt || "").trim();
  const status = VALID_STATUSES.includes(payload.status)
    ? payload.status
    : "published";

  const now = new Date();
  const displayDate =
    String(payload.date || payload.displayDate || "").trim() ||
    formatDisplayDate(now);

  const publishedAtSql =
    status === "published"
      ? now.toISOString().slice(0, 19).replace("T", " ")
      : null;

  return {
    rawSlugSource: String(payload.slug || "").trim() || title,
    title,
    category: String(payload.category || "UAE Market Insights").trim(),
    read_time:
      String(payload.readTime || "").trim() ||
      estimateReadTime(sections, excerpt),
    cover_image:
      String(payload.image || payload.coverImage || "").trim() ||
      "/images/hero-banner.jpg",
    excerpt,
    sections_json: JSON.stringify(sections),
    meta_title:
      String(payload.metaTitle || "").trim() ||
      `${title} | We The Car Buyers`,
    meta_description: String(payload.metaDescription || excerpt).trim().slice(0, 315),
    status,
    display_date: displayDate,
    published_at: publishedAtSql,
  };
}

// ============================================================================
// PUBLIC READS (Cached in Shared RAM — `status = 'published'` Only)
// ============================================================================

export async function getPublishedBlogs() {
  return getOrSetCache("blogs", "published_all", async () =>
    withDbFallback(
      async (pool) => {
        const [rows] = await pool.execute(
          `SELECT * FROM ${tableName("blog_posts")}
           WHERE \`status\` = 'published'
           ORDER BY COALESCE(\`published_at\`, \`created_at\`) DESC, \`id\` DESC`
        );
        return rows.map(mapBlogRowToModel).filter(Boolean);
      },
      () => BLOG_POSTS.map(mapFallbackBlog)
    )
  );
}

export async function getPublishedBlogBySlug(slug) {
  const cleanSlug = String(slug || "").trim();
  if (!cleanSlug) return null;

  return getOrSetCache("blogs", `slug:${cleanSlug}`, async () =>
    withDbFallback(
      async (pool) => {
        const [rows] = await pool.execute(
          `SELECT * FROM ${tableName("blog_posts")}
           WHERE \`slug\` = ? AND \`status\` = 'published'
           LIMIT 1`,
          [cleanSlug]
        );
        return mapBlogRowToModel(rows[0]);
      },
      () => {
        const idx = BLOG_POSTS.findIndex((p) => p.slug === cleanSlug);
        return idx >= 0 ? mapFallbackBlog(BLOG_POSTS[idx], idx) : null;
      }
    )
  );
}

// ============================================================================
// ADMIN CRUD (Live DB Queries + Instant Cache Invalidation)
// ============================================================================

export async function listAdminBlogs({ search = "", status = "all" } = {}) {
  const pool = getPool();
  const conditions = [];
  const params = [];

  if (status && status !== "all" && VALID_STATUSES.includes(status)) {
    conditions.push("`status` = ?");
    params.push(status);
  }

  const trimmedSearch = String(search || "").trim();
  if (trimmedSearch) {
    conditions.push("(`title` LIKE ? OR `category` LIKE ? OR `slug` LIKE ?)");
    const likeTerm = `%${trimmedSearch}%`;
    params.push(likeTerm, likeTerm, likeTerm);
  }

  const whereSql =
    conditions.length > 0 ? `WHERE ${conditions.join(" AND ")}` : "";

  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("blog_posts")}
     ${whereSql}
     ORDER BY \`id\` DESC`,
    params
  );

  return rows.map(mapBlogRowToModel).filter(Boolean);
}

export async function getAdminBlogById(id) {
  const pool = getPool();
  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("blog_posts")} WHERE \`id\` = ? LIMIT 1`,
    [Number(id)]
  );
  return mapBlogRowToModel(rows[0]);
}

export async function createBlog(payload) {
  const pool = getPool();
  const data = normalizeBlogWritePayload(payload);
  const uniqueSlug = await ensureUniqueBlogSlug(pool, data.rawSlugSource);

  const [result] = await pool.execute(
    `INSERT INTO ${tableName("blog_posts")} (
      \`slug\`, \`title\`, \`category\`, \`read_time\`, \`cover_image\`,
      \`excerpt\`, \`sections_json\`, \`meta_title\`, \`meta_description\`,
      \`status\`, \`display_date\`, \`published_at\`
    ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
    [
      uniqueSlug,
      data.title,
      data.category,
      data.read_time,
      data.cover_image,
      data.excerpt,
      data.sections_json,
      data.meta_title,
      data.meta_description,
      data.status,
      data.display_date,
      data.published_at,
    ]
  );

  invalidateCacheTag("blogs");
  invalidateCacheTag("dashboard");

  return getAdminBlogById(result.insertId);
}

export async function updateBlog(id, payload) {
  const numericId = Number(id);
  const pool = getPool();
  const existing = await getAdminBlogById(numericId);
  if (!existing) return null;

  const data = normalizeBlogWritePayload({
    ...payload,
    displayDate: payload.date || existing.date,
  });

  const uniqueSlug = await ensureUniqueBlogSlug(
    pool,
    payload.slug || existing.slug || data.rawSlugSource,
    numericId
  );

  const publishedAtToSave =
    data.status === "published"
      ? existing.publishedAt || data.published_at
      : existing.publishedAt;

  await pool.execute(
    `UPDATE ${tableName("blog_posts")} SET
      \`slug\` = ?, \`title\` = ?, \`category\` = ?, \`read_time\` = ?,
      \`cover_image\` = ?, \`excerpt\` = ?, \`sections_json\` = ?,
      \`meta_title\` = ?, \`meta_description\` = ?, \`status\` = ?,
      \`display_date\` = ?, \`published_at\` = ?
     WHERE \`id\` = ?`,
    [
      uniqueSlug,
      data.title,
      data.category,
      data.read_time,
      data.cover_image,
      data.excerpt,
      data.sections_json,
      data.meta_title,
      data.meta_description,
      data.status,
      data.display_date,
      publishedAtToSave,
      numericId,
    ]
  );

  invalidateCacheTag("blogs");
  invalidateCacheTag("dashboard");

  return getAdminBlogById(numericId);
}

export async function deleteBlog(id) {
  const pool = getPool();
  const [result] = await pool.execute(
    `DELETE FROM ${tableName("blog_posts")} WHERE \`id\` = ?`,
    [Number(id)]
  );

  invalidateCacheTag("blogs");
  invalidateCacheTag("dashboard");

  return result.affectedRows > 0;
}

