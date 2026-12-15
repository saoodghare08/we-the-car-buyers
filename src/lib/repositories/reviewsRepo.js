import { getPool, tableName, withDbFallback } from "../db.js";
import { getOrSetCache, invalidateCacheTag } from "../cache.js";
import { formatDisplayDate, safeJsonParse } from "../slugify.js";
import { INITIAL_CUSTOMER_REVIEWS } from "../../data/sitePagesData.js";

const VALID_STATUSES = ["pending", "approved", "rejected"];
export const MAX_REVIEW_IMAGES = 3;

export function sanitizeReviewImages(raw) {
  const list = Array.isArray(raw) ? raw : [];
  const seen = new Set();
  const clean = [];

  for (const item of list) {
    const url = String(item || "").trim();
    if (!url || url.length > 500) continue;
    const isSafeLocalPath =
      (url.startsWith("/uploads/") || url.startsWith("/images/")) &&
      !url.includes("..") &&
      !url.includes("\\");
    if (!isSafeLocalPath) continue;
    if (seen.has(url)) continue;
    seen.add(url);
    clean.push(url);
    if (clean.length >= MAX_REVIEW_IMAGES) break;
  }

  return clean;
}

async function ensureReviewsImagesColumn(pool) {
  if (globalThis.__wtcbReviewsImagesColumnReady) return;
  if (!globalThis.__wtcbReviewsImagesColumnPromise) {
    globalThis.__wtcbReviewsImagesColumnPromise = (async () => {
      const tbl = tableName("reviews");
      const [cols] = await pool.query(
        `SHOW COLUMNS FROM ${tbl} LIKE 'images_json'`
      );
      if (!Array.isArray(cols) || cols.length === 0) {
        await pool.query(
          `ALTER TABLE ${tbl} ADD COLUMN \`images_json\` TEXT NULL DEFAULT NULL AFTER \`review_text\``
        );
      }
      globalThis.__wtcbReviewsImagesColumnReady = true;
    })().catch((err) => {
      globalThis.__wtcbReviewsImagesColumnPromise = null;
      throw err;
    });
  }
  await globalThis.__wtcbReviewsImagesColumnPromise;
}

function mapReviewRowToModel(row) {
  if (!row) return null;
  const parsedImages = row.images_json
    ? sanitizeReviewImages(safeJsonParse(row.images_json, []))
    : [];

  return {
    id: `rev-${row.id}`,
    dbId: Number(row.id),
    name: row.name,
    date:
      row.display_date ||
      (row.created_at ? formatDisplayDate(row.created_at) : ""),
    rating: Math.min(5, Math.max(1, Number(row.rating) || 5)),
    title: row.title || "",
    vehicle: row.vehicle || "Verified Seller — UAE",
    review: row.review_text || "",
    images: parsedImages,
    verified: Boolean(row.verified),
    status: row.status || "approved",
    createdAt: row.created_at || null,
  };
}

// ============================================================================
// PUBLIC READS & SUBMISSIONS
// ============================================================================

export async function getApprovedReviews(limit = 200) {
  const safeLimit = Math.min(500, Math.max(1, Number(limit) || 200));

  return getOrSetCache("reviews", `approved:${safeLimit}`, async () =>
    withDbFallback(
      async (pool) => {
        await ensureReviewsImagesColumn(pool);
        const [rows] = await pool.query(
          `SELECT * FROM ${tableName("reviews")}
           WHERE \`status\` = 'approved'
           ORDER BY \`created_at\` DESC, \`id\` DESC
           LIMIT ${safeLimit}`
        );
        return rows.map(mapReviewRowToModel);
      },
      () =>
        INITIAL_CUSTOMER_REVIEWS.slice(0, safeLimit).map((rev, idx) => ({
          ...rev,
          images: sanitizeReviewImages(rev.images),
          dbId: idx + 1,
          status: "approved",
        }))
    )
  );
}

export async function submitPublicReview(payload = {}) {
  const name = String(payload.name || "").trim();
  const reviewText = String(payload.review || payload.reviewText || "").trim();
  if (!name || !reviewText) {
    throw new Error("Your name and review message are required.");
  }

  const rating = Math.min(5, Math.max(1, Number(payload.rating) || 5));
  const title = String(payload.title || "").trim();
  const vehicle =
    String(payload.vehicle || "").trim() || "Car Seller — Dubai";
  const images = sanitizeReviewImages(payload.images);
  const imagesJson = images.length > 0 ? JSON.stringify(images) : null;
  const displayDate = formatDisplayDate(new Date());

  const pool = getPool();
  await ensureReviewsImagesColumn(pool);

  const [result] = await pool.execute(
    `INSERT INTO ${tableName("reviews")} (
      \`name\`, \`rating\`, \`title\`, \`vehicle\`, \`review_text\`,
      \`images_json\`, \`verified\`, \`status\`, \`display_date\`
    ) VALUES (?, ?, ?, ?, ?, ?, 0, 'pending', ?)`,
    [
      name.slice(0, 140),
      rating,
      title.slice(0, 200),
      vehicle.slice(0, 160),
      reviewText.slice(0, 2500),
      imagesJson,
      displayDate,
    ]
  );

  invalidateCacheTag("dashboard");

  return {
    id: result.insertId,
    status: "pending",
    images,
  };
}

// ============================================================================
// ADMIN MODERATION CRUD
// ============================================================================

export async function listAdminReviews({ status = "all" } = {}) {
  const pool = getPool();
  await ensureReviewsImagesColumn(pool);
  const params = [];
  let whereSql = "";

  if (status && status !== "all" && VALID_STATUSES.includes(status)) {
    whereSql = "WHERE `status` = ?";
    params.push(status);
  }

  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("reviews")}
     ${whereSql}
     ORDER BY FIELD(\`status\`, 'pending', 'approved', 'rejected'), \`created_at\` DESC, \`id\` DESC`,
    params
  );

  return rows.map(mapReviewRowToModel);
}

export async function createAdminReview(payload = {}) {
  const name = String(payload.name || "").trim();
  const reviewText = String(payload.review || payload.reviewText || "").trim();
  if (!name || !reviewText) {
    throw new Error("Customer name and review text are required.");
  }

  const rating = Math.min(5, Math.max(1, Number(payload.rating) || 5));
  const title = String(payload.title || "").trim();
  const vehicle =
    String(payload.vehicle || "").trim() || "Verified Seller — Dubai";
  const images = sanitizeReviewImages(payload.images);
  const imagesJson = images.length > 0 ? JSON.stringify(images) : null;
  const verified =
    payload.verified !== undefined ? (payload.verified ? 1 : 0) : 1;
  const status = VALID_STATUSES.includes(payload.status)
    ? payload.status
    : "approved";
  const displayDate =
    String(payload.date || "").trim() || formatDisplayDate(new Date());

  const pool = getPool();
  await ensureReviewsImagesColumn(pool);

  const [result] = await pool.execute(
    `INSERT INTO ${tableName("reviews")} (
      \`name\`, \`rating\`, \`title\`, \`vehicle\`, \`review_text\`,
      \`images_json\`, \`verified\`, \`status\`, \`display_date\`
    ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)`,
    [
      name,
      rating,
      title,
      vehicle,
      reviewText,
      imagesJson,
      verified,
      status,
      displayDate,
    ]
  );

  invalidateCacheTag("reviews");
  invalidateCacheTag("dashboard");

  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("reviews")} WHERE \`id\` = ? LIMIT 1`,
    [result.insertId]
  );
  return mapReviewRowToModel(rows[0]);
}

export async function updateReviewModeration(id, patch = {}) {
  const numericId = Number(id);
  const pool = getPool();
  await ensureReviewsImagesColumn(pool);

  const [existingRows] = await pool.execute(
    `SELECT * FROM ${tableName("reviews")} WHERE \`id\` = ? LIMIT 1`,
    [numericId]
  );
  if (!existingRows[0]) {
    return { review: null, removedImages: [] };
  }
  const previousModel = mapReviewRowToModel(existingRows[0]);

  const updates = [];
  const params = [];
  let removedImages = [];

  if (patch.status !== undefined && VALID_STATUSES.includes(patch.status)) {
    updates.push("`status` = ?");
    params.push(patch.status);
  }
  if (patch.verified !== undefined) {
    updates.push("`verified` = ?");
    params.push(patch.verified ? 1 : 0);
  }
  if (patch.name !== undefined) {
    updates.push("`name` = ?");
    params.push(String(patch.name).trim());
  }
  if (patch.title !== undefined) {
    updates.push("`title` = ?");
    params.push(String(patch.title).trim());
  }
  if (patch.vehicle !== undefined) {
    updates.push("`vehicle` = ?");
    params.push(String(patch.vehicle).trim());
  }
  if (patch.review !== undefined) {
    updates.push("`review_text` = ?");
    params.push(String(patch.review).trim());
  }
  if (patch.rating !== undefined) {
    updates.push("`rating` = ?");
    params.push(Math.min(5, Math.max(1, Number(patch.rating) || 5)));
  }
  if (patch.images !== undefined) {
    const nextImages = sanitizeReviewImages(patch.images);
    updates.push("`images_json` = ?");
    params.push(nextImages.length > 0 ? JSON.stringify(nextImages) : null);
    const nextSet = new Set(nextImages);
    removedImages = (previousModel.images || []).filter(
      (img) => !nextSet.has(img)
    );
  }

  if (updates.length > 0) {
    params.push(numericId);
    await pool.execute(
      `UPDATE ${tableName("reviews")} SET ${updates.join(", ")} WHERE \`id\` = ?`,
      params
    );
  }

  invalidateCacheTag("reviews");
  invalidateCacheTag("dashboard");

  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("reviews")} WHERE \`id\` = ? LIMIT 1`,
    [numericId]
  );
  return {
    review: mapReviewRowToModel(rows[0]),
    removedImages,
  };
}

export async function deleteReview(id) {
  const numericId = Number(id);
  const pool = getPool();
  await ensureReviewsImagesColumn(pool);

  const [existingRows] = await pool.execute(
    `SELECT * FROM ${tableName("reviews")} WHERE \`id\` = ? LIMIT 1`,
    [numericId]
  );
  const previousModel = existingRows[0]
    ? mapReviewRowToModel(existingRows[0])
    : null;

  const [result] = await pool.execute(
    `DELETE FROM ${tableName("reviews")} WHERE \`id\` = ?`,
    [numericId]
  );

  invalidateCacheTag("reviews");
  invalidateCacheTag("dashboard");

  return {
    deleted: result.affectedRows > 0,
    removedImages: previousModel?.images || [],
  };
}
