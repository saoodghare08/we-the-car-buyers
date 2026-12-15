import { getPool, tableName, withDbFallback } from "../db.js";
import { getOrSetCache, invalidateCacheTag } from "../cache.js";
import {
  slugifyText,
  parseNumericInt,
  formatAedPrice,
  estimateMonthlyEmi,
  formatMileageKm,
  safeJsonParse,
} from "../slugify.js";
import { MOTORS_INVENTORY } from "../../data/carsData.js";

const VALID_CATEGORIES = ["suv", "sedan", "coupe", "pickup", "other"];
const VALID_STATUSES = ["available", "reserved", "sold"];

function mapCarRowToModel(row) {
  if (!row) return null;
  const priceAed = Number(row.price_aed) || 0;
  const mileageKm = Number(row.mileage_km) || 0;
  const galleryRaw = safeJsonParse(row.gallery_json, []);
  const gallery =
    Array.isArray(galleryRaw) && galleryRaw.length > 0
      ? galleryRaw.filter(Boolean)
      : [row.cover_image].filter(Boolean);

  return {
    id: String(row.id),
    dbId: Number(row.id),
    legacyKey: row.legacy_key || null,
    slug: row.slug,
    title: row.title,
    subtitle: row.subtitle || "",
    make: row.make || "",
    model: row.model || "",
    year: Number(row.year) || 2024,
    category: row.category || "suv",
    status: row.status || "available",
    featuredOnHome: Boolean(row.featured_on_home),
    priceAed,
    formattedPrice: formatAedPrice(priceAed),
    monthlyEmi: row.monthly_emi || estimateMonthlyEmi(priceAed),
    mileageKm,
    mileage: formatMileageKm(mileageKm),
    spec: row.spec || "GCC Specs",
    trim: row.trim || "",
    transmission: row.transmission || "Automatic",
    exteriorColor: row.exterior_color || "",
    interiorColor: row.interior_color || "",
    location: row.location || "Al Quoz 3, Dubai",
    badge:
      row.status === "reserved"
        ? "Reserved"
        : row.badge || "Inspected",
    rawBadge: row.badge || "",
    image: row.cover_image || gallery[0] || "/images/car-porsche-macan.webp",
    gallery,
    about: safeJsonParse(row.about_json, []),
    premiumFeatures: safeJsonParse(row.premium_features_json, []),
    detailedSpecs: safeJsonParse(row.detailed_specs_json, []),
    sortOrder: Number(row.sort_order) || 0,
    createdAt: row.created_at || null,
    updatedAt: row.updated_at || null,
  };
}

function mapFallbackCar(car, index) {
  return {
    ...car,
    dbId: index + 1,
    make: car.make || car.title.split(" ")[0] || "",
    model: car.model || car.title.split(" ").slice(1).join(" ") || "",
    status: car.status || "available",
    mileageKm: parseNumericInt(car.mileage, 0),
    rawBadge: car.badge || "",
    sortOrder: index + 1,
  };
}

async function ensureUniqueCarSlug(pool, desiredSlug, excludeId = null) {
  const base = slugifyText(desiredSlug) || `vehicle-${Date.now()}`;
  let candidate = base;
  let suffix = 2;

  while (true) {
    const query = excludeId
      ? `SELECT \`id\` FROM ${tableName("cars")} WHERE \`slug\` = ? AND \`id\` != ? LIMIT 1`
      : `SELECT \`id\` FROM ${tableName("cars")} WHERE \`slug\` = ? LIMIT 1`;
    const params = excludeId ? [candidate, Number(excludeId)] : [candidate];
    const [rows] = await pool.execute(query, params);
    if (rows.length === 0) return candidate;
    candidate = `${base.slice(0, 170)}-${suffix}`;
    suffix += 1;
  }
}

function normalizeCarWritePayload(payload = {}) {
  const title = String(payload.title || "").trim();
  if (!title) {
    throw new Error("Vehicle title is required.");
  }

  const year = Math.min(2030, Math.max(1980, parseNumericInt(payload.year, 2024)));
  const priceAed = parseNumericInt(payload.priceAed ?? payload.price_aed, 0);
  const mileageKm = parseNumericInt(
    payload.mileageKm ?? payload.mileage_km ?? payload.mileage,
    0
  );

  const category = VALID_CATEGORIES.includes(payload.category)
    ? payload.category
    : "suv";
  const status = VALID_STATUSES.includes(payload.status)
    ? payload.status
    : "available";

  const galleryList = Array.isArray(payload.gallery)
    ? payload.gallery.map((u) => String(u || "").trim()).filter(Boolean)
    : [];
  const coverImage =
    String(payload.coverImage || payload.image || galleryList[0] || "").trim() ||
    "/images/car-porsche-macan.webp";

  const finalGallery =
    galleryList.length > 0
      ? [coverImage, ...galleryList.filter((u) => u !== coverImage)]
      : [coverImage];

  const aboutList = Array.isArray(payload.about)
    ? payload.about.map((p) => String(p || "").trim()).filter(Boolean)
    : [];

  const premiumFeatures = Array.isArray(payload.premiumFeatures)
    ? payload.premiumFeatures
        .map((item) => ({
          title: String(item?.title || "").trim(),
          detail: String(item?.detail || "").trim(),
        }))
        .filter((item) => item.title)
    : [];

  const detailedSpecs = Array.isArray(payload.detailedSpecs)
    ? payload.detailedSpecs
        .map((item) => ({
          label: String(item?.label || "").trim(),
          value: String(item?.value || "").trim(),
        }))
        .filter((item) => item.label && item.value)
    : [];

  const spec = String(payload.spec || "GCC Specs").trim();
  const autoSubtitle =
    String(payload.subtitle || "").trim() ||
    [spec, formatMileageKm(mileageKm), payload.badge]
      .filter(Boolean)
      .join(" | ");

  const rawSlugSource =
    String(payload.slug || "").trim() ||
    `${year}-${title}-${spec}-${mileageKm}-km`;

  return {
    rawSlugSource,
    title,
    subtitle: autoSubtitle,
    make: String(payload.make || "").trim(),
    model: String(payload.model || "").trim(),
    year,
    category,
    status,
    featured_on_home: payload.featuredOnHome ? 1 : 0,
    price_aed: priceAed,
    monthly_emi:
      String(payload.monthlyEmi || "").trim() || estimateMonthlyEmi(priceAed),
    mileage_km: mileageKm,
    spec,
    trim: String(payload.trim || "").trim(),
    transmission: String(payload.transmission || "Automatic").trim(),
    exterior_color: String(payload.exteriorColor || "").trim(),
    interior_color: String(payload.interiorColor || "").trim(),
    location: String(payload.location || "Al Quoz 3, Dubai").trim(),
    badge: String(payload.rawBadge ?? payload.badge ?? "").trim(),
    cover_image: coverImage,
    gallery_json: JSON.stringify(finalGallery),
    about_json: JSON.stringify(aboutList),
    premium_features_json: JSON.stringify(premiumFeatures),
    detailed_specs_json: JSON.stringify(detailedSpecs),
    sort_order: Number.isFinite(Number(payload.sortOrder))
      ? Number(payload.sortOrder)
      : 0,
  };
}

// ============================================================================
// PUBLIC READS (Cached in Shared RAM — Strictly Hides `status = 'sold'`)
// ============================================================================

export async function getPublicCars() {
  return getOrSetCache("cars", "public_all", async () =>
    withDbFallback(
      async (pool) => {
        const [rows] = await pool.execute(
          `SELECT * FROM ${tableName("cars")}
           WHERE \`status\` IN ('available', 'reserved')
           ORDER BY \`featured_on_home\` DESC, \`sort_order\` ASC, \`id\` DESC`
        );
        return rows.map(mapCarRowToModel);
      },
      () =>
        MOTORS_INVENTORY.map(mapFallbackCar).filter(
          (car) => car.status !== "sold"
        )
    )
  );
}

export async function getFeaturedHomeCars(limit = 8) {
  const allPublic = await getPublicCars();
  const featured = allPublic.filter((car) => car.featuredOnHome);
  if (featured.length >= limit) {
    return featured.slice(0, limit);
  }
  const nonFeatured = allPublic.filter((car) => !car.featuredOnHome);
  return [...featured, ...nonFeatured].slice(0, limit);
}

export async function getPublicCarBySlug(slug) {
  const cleanSlug = String(slug || "").trim();
  if (!cleanSlug) return null;

  return getOrSetCache("cars", `slug:${cleanSlug}`, async () =>
    withDbFallback(
      async (pool) => {
        const [rows] = await pool.execute(
          `SELECT * FROM ${tableName("cars")}
           WHERE \`slug\` = ? AND \`status\` IN ('available', 'reserved')
           LIMIT 1`,
          [cleanSlug]
        );
        return mapCarRowToModel(rows[0]);
      },
      () => {
        const found = MOTORS_INVENTORY.map(mapFallbackCar).find(
          (c) => c.slug === cleanSlug && c.status !== "sold"
        );
        return found || null;
      }
    )
  );
}

export async function getSimilarPublicCars(
  excludeSlug,
  preferredCategory = "suv",
  limit = 3
) {
  const allPublic = await getPublicCars();
  const candidates = allPublic.filter((c) => c.slug !== excludeSlug);
  const sameCategory = candidates.filter(
    (c) => c.category === preferredCategory
  );
  const others = candidates.filter((c) => c.category !== preferredCategory);
  return [...sameCategory, ...others].slice(0, limit);
}

// ============================================================================
// ADMIN CRUD (Live DB Queries + Instant Cache Invalidation)
// ============================================================================

export async function listAdminCars({
  search = "",
  status = "all",
  category = "all",
} = {}) {
  const pool = getPool();
  const conditions = [];
  const params = [];

  if (status && status !== "all" && VALID_STATUSES.includes(status)) {
    conditions.push("`status` = ?");
    params.push(status);
  }

  if (category && category !== "all" && VALID_CATEGORIES.includes(category)) {
    conditions.push("`category` = ?");
    params.push(category);
  }

  const trimmedSearch = String(search || "").trim();
  if (trimmedSearch) {
    conditions.push(
      "(`title` LIKE ? OR `make` LIKE ? OR `model` LIKE ? OR `slug` LIKE ?)"
    );
    const likeTerm = `%${trimmedSearch}%`;
    params.push(likeTerm, likeTerm, likeTerm, likeTerm);
  }

  const whereSql =
    conditions.length > 0 ? `WHERE ${conditions.join(" AND ")}` : "";

  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("cars")}
     ${whereSql}
     ORDER BY \`sort_order\` ASC, \`id\` DESC`,
    params
  );

  return rows.map(mapCarRowToModel);
}

export async function getAdminCarById(id) {
  const pool = getPool();
  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("cars")} WHERE \`id\` = ? LIMIT 1`,
    [Number(id)]
  );
  return mapCarRowToModel(rows[0]);
}

export async function createCar(payload) {
  const pool = getPool();
  const data = normalizeCarWritePayload(payload);
  const uniqueSlug = await ensureUniqueCarSlug(pool, data.rawSlugSource);

  const [result] = await pool.execute(
    `INSERT INTO ${tableName("cars")} (
      \`slug\`, \`title\`, \`subtitle\`, \`make\`, \`model\`, \`year\`,
      \`category\`, \`status\`, \`featured_on_home\`, \`price_aed\`, \`monthly_emi\`,
      \`mileage_km\`, \`spec\`, \`trim\`, \`transmission\`, \`exterior_color\`,
      \`interior_color\`, \`location\`, \`badge\`, \`cover_image\`, \`gallery_json\`,
      \`about_json\`, \`premium_features_json\`, \`detailed_specs_json\`, \`sort_order\`
    ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
    [
      uniqueSlug,
      data.title,
      data.subtitle,
      data.make,
      data.model,
      data.year,
      data.category,
      data.status,
      data.featured_on_home,
      data.price_aed,
      data.monthly_emi,
      data.mileage_km,
      data.spec,
      data.trim,
      data.transmission,
      data.exterior_color,
      data.interior_color,
      data.location,
      data.badge,
      data.cover_image,
      data.gallery_json,
      data.about_json,
      data.premium_features_json,
      data.detailed_specs_json,
      data.sort_order,
    ]
  );

  invalidateCacheTag("cars");
  invalidateCacheTag("dashboard");

  return getAdminCarById(result.insertId);
}

export async function updateCar(id, payload) {
  const numericId = Number(id);
  const pool = getPool();
  const existing = await getAdminCarById(numericId);
  if (!existing) return null;

  const data = normalizeCarWritePayload(payload);
  const uniqueSlug = await ensureUniqueCarSlug(
    pool,
    payload.slug || existing.slug || data.rawSlugSource,
    numericId
  );

  await pool.execute(
    `UPDATE ${tableName("cars")} SET
      \`slug\` = ?, \`title\` = ?, \`subtitle\` = ?, \`make\` = ?, \`model\` = ?,
      \`year\` = ?, \`category\` = ?, \`status\` = ?, \`featured_on_home\` = ?,
      \`price_aed\` = ?, \`monthly_emi\` = ?, \`mileage_km\` = ?, \`spec\` = ?,
      \`trim\` = ?, \`transmission\` = ?, \`exterior_color\` = ?, \`interior_color\` = ?,
      \`location\` = ?, \`badge\` = ?, \`cover_image\` = ?, \`gallery_json\` = ?,
      \`about_json\` = ?, \`premium_features_json\` = ?, \`detailed_specs_json\` = ?,
      \`sort_order\` = ?
     WHERE \`id\` = ?`,
    [
      uniqueSlug,
      data.title,
      data.subtitle,
      data.make,
      data.model,
      data.year,
      data.category,
      data.status,
      data.featured_on_home,
      data.price_aed,
      data.monthly_emi,
      data.mileage_km,
      data.spec,
      data.trim,
      data.transmission,
      data.exterior_color,
      data.interior_color,
      data.location,
      data.badge,
      data.cover_image,
      data.gallery_json,
      data.about_json,
      data.premium_features_json,
      data.detailed_specs_json,
      data.sort_order,
      numericId,
    ]
  );

  invalidateCacheTag("cars");
  invalidateCacheTag("dashboard");

  return getAdminCarById(numericId);
}

export async function updateCarQuickFlags(id, patch = {}) {
  const numericId = Number(id);
  const pool = getPool();
  const updates = [];
  const params = [];

  if (patch.status !== undefined && VALID_STATUSES.includes(patch.status)) {
    updates.push("`status` = ?");
    params.push(patch.status);
  }

  if (patch.featuredOnHome !== undefined) {
    updates.push("`featured_on_home` = ?");
    params.push(patch.featuredOnHome ? 1 : 0);
  }

  if (patch.sortOrder !== undefined && Number.isFinite(Number(patch.sortOrder))) {
    updates.push("`sort_order` = ?");
    params.push(Number(patch.sortOrder));
  }

  if (updates.length === 0) {
    return getAdminCarById(numericId);
  }

  params.push(numericId);
  await pool.execute(
    `UPDATE ${tableName("cars")} SET ${updates.join(", ")} WHERE \`id\` = ?`,
    params
  );

  invalidateCacheTag("cars");
  invalidateCacheTag("dashboard");

  return getAdminCarById(numericId);
}

export async function deleteCar(id) {
  const pool = getPool();
  const [result] = await pool.execute(
    `DELETE FROM ${tableName("cars")} WHERE \`id\` = ?`,
    [Number(id)]
  );

  invalidateCacheTag("cars");
  invalidateCacheTag("dashboard");

  return result.affectedRows > 0;
}

