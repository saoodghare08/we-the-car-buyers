import { getPool, tableName, withDbFallback } from "../db.js";
import {
  getOrSetCache,
  invalidateCacheTag,
  HEAVY_CACHE_TTL_MS,
} from "../cache.js";
import { safeJsonParse } from "../slugify.js";
import {
  CAR_MAKES_MODELS,
  UAE_EMIRATES,
  REQUIRED_DOCUMENTS,
} from "../../data/carsData.js";
import { COMPANY_CONTACT_INFO } from "../../data/sitePagesData.js";

const DEFAULT_WHATSAPP_NUMBER = "971525818404";
const DEFAULT_WHATSAPP_MESSAGE =
  "Hi We The Car Buyers, I would like assistance with buying or selling a car in Dubai.";
const DEFAULT_GOOGLE_MAPS_URL =
  "https://maps.app.goo.gl/nNYceeGEc3CMfYC68?g_st=ic";
const DEFAULT_GOOGLE_MAP_EMBED_URL =
  "https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3612.3562669554767!2d55.2107187!3d25.123643400000002!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3e5f43c94a1fee61%3A0x274c60fbd2a8e735!2sWETHECARBUYERS.COM!5e0!3m2!1sen!2sae!4v1795499924787!5m2!1sen!2sae";

export function toTelHref(phoneStr) {
  const cleaned = String(phoneStr || "").replace(/[^0-9+]/g, "");
  if (!cleaned) return "tel:+971525818404";
  return `tel:${cleaned.startsWith("+") ? cleaned : `+${cleaned}`}`;
}

export function toWhatsAppUrl(whatsappNumber, greetingText) {
  const digits = String(whatsappNumber || DEFAULT_WHATSAPP_NUMBER).replace(
    /\D/g,
    ""
  );
  const normalized = digits.startsWith("0")
    ? `971${digits.slice(1)}`
    : digits || DEFAULT_WHATSAPP_NUMBER;
  const msg = String(greetingText || DEFAULT_WHATSAPP_MESSAGE).trim();
  return msg
    ? `https://wa.me/${normalized}?text=${encodeURIComponent(msg)}`
    : `https://wa.me/${normalized}`;
}

export function buildDefaultBusinessContact() {
  return {
    legalName: COMPANY_CONTACT_INFO.legalName || "WeTheCarBuyers.com",
    established: COMPANY_CONTACT_INFO.established || "2015",
    primaryPhone: COMPANY_CONTACT_INFO.primaryPhone || "+971 52 581 8404",
    primaryPhoneHref: toTelHref(
      COMPANY_CONTACT_INFO.primaryPhone || "+971 52 581 8404"
    ),
    supportPhone: COMPANY_CONTACT_INFO.supportPhone || "+971 58 233 3645",
    supportPhoneHref: toTelHref(
      COMPANY_CONTACT_INFO.supportPhone || "+971 58 233 3645"
    ),
    whatsappNumber: DEFAULT_WHATSAPP_NUMBER,
    whatsappDefaultMessage: DEFAULT_WHATSAPP_MESSAGE,
    whatsappUrl: toWhatsAppUrl(
      DEFAULT_WHATSAPP_NUMBER,
      DEFAULT_WHATSAPP_MESSAGE
    ),
    email: COMPANY_CONTACT_INFO.email || "wethecarbuyers@gmail.com",
    addressFull: COMPANY_CONTACT_INFO.addressFull,
    addressShort: COMPANY_CONTACT_INFO.addressShort,
    workingHours: COMPANY_CONTACT_INFO.workingHours,
    googleMapsUrl:
      COMPANY_CONTACT_INFO.googleMapsUrl || DEFAULT_GOOGLE_MAPS_URL,
    googleMapEmbedUrl: DEFAULT_GOOGLE_MAP_EMBED_URL,
    instagramUrl: "",
    facebookUrl: "",
    tiktokUrl: "",
    linkedinUrl: "",
    contactPillars: COMPANY_CONTACT_INFO.contactPillars || [],
    requiredDocuments: REQUIRED_DOCUMENTS || [],
  };
}

export function normalizeBusinessContact(raw = {}) {
  const defaults = buildDefaultBusinessContact();
  const primaryPhone = String(
    raw.primaryPhone ?? defaults.primaryPhone
  ).trim();
  const supportPhone = String(
    raw.supportPhone ?? defaults.supportPhone
  ).trim();
  const whatsappNumber = String(
    raw.whatsappNumber ?? defaults.whatsappNumber
  )
    .replace(/\D/g, "")
    .trim() || DEFAULT_WHATSAPP_NUMBER;
  const whatsappDefaultMessage = String(
    raw.whatsappDefaultMessage ?? defaults.whatsappDefaultMessage
  ).trim();

  const contactPillars = Array.isArray(raw.contactPillars)
    ? raw.contactPillars.map((s) => String(s || "").trim()).filter(Boolean)
    : defaults.contactPillars;

  const requiredDocuments = Array.isArray(raw.requiredDocuments)
    ? raw.requiredDocuments.map((s) => String(s || "").trim()).filter(Boolean)
    : defaults.requiredDocuments;

  return {
    legalName: String(raw.legalName ?? defaults.legalName).trim(),
    established: String(raw.established ?? defaults.established).trim(),
    primaryPhone,
    primaryPhoneHref: toTelHref(primaryPhone),
    supportPhone,
    supportPhoneHref: toTelHref(supportPhone),
    whatsappNumber,
    whatsappDefaultMessage,
    whatsappUrl: toWhatsAppUrl(whatsappNumber, whatsappDefaultMessage),
    email: String(raw.email ?? defaults.email).trim(),
    addressFull: String(raw.addressFull ?? defaults.addressFull).trim(),
    addressShort: String(raw.addressShort ?? defaults.addressShort).trim(),
    workingHours: String(raw.workingHours ?? defaults.workingHours).trim(),
    googleMapsUrl:
      String(raw.googleMapsUrl || "").trim() || defaults.googleMapsUrl,
    googleMapEmbedUrl: String(
      raw.googleMapEmbedUrl ?? defaults.googleMapEmbedUrl
    ).trim(),
    instagramUrl: String(raw.instagramUrl ?? "").trim(),
    facebookUrl: String(raw.facebookUrl ?? "").trim(),
    tiktokUrl: String(raw.tiktokUrl ?? "").trim(),
    linkedinUrl: String(raw.linkedinUrl ?? "").trim(),
    contactPillars,
    requiredDocuments,
  };
}

export function buildDefaultValuationSettings() {
  return {
    yearStart: 2014,
    yearEnd: 2026,
    emirates: [...UAE_EMIRATES],
  };
}

export function normalizeValuationSettings(raw = {}) {
  const defaults = buildDefaultValuationSettings();
  const yearStart = Math.max(
    1980,
    Math.min(2035, Number(raw.yearStart) || defaults.yearStart)
  );
  const yearEnd = Math.max(
    yearStart,
    Math.min(2035, Number(raw.yearEnd) || defaults.yearEnd)
  );
  const emirates =
    Array.isArray(raw.emirates) && raw.emirates.length > 0
      ? raw.emirates.map((e) => String(e || "").trim()).filter(Boolean)
      : defaults.emirates;

  const years = [];
  for (let yr = yearEnd; yr >= yearStart; yr -= 1) {
    years.push(String(yr));
  }

  return {
    yearStart,
    yearEnd,
    years,
    emirates,
  };
}

function mapMakeRow(row) {
  if (!row) return null;
  const models = safeJsonParse(row.models_json, []);
  return {
    id: Number(row.id),
    makeName: row.make_name,
    models: Array.isArray(models)
      ? models.map((m) => String(m || "").trim()).filter(Boolean)
      : [],
    isActive: Boolean(row.is_active),
    sortOrder: Number(row.sort_order) || 0,
    updatedAt: row.updated_at || null,
  };
}

// ============================================================================
// HEAVILY CACHED PUBLIC READS (`24h` V8 RAM Cache — Zero DB Hits)
// ============================================================================

export async function getBusinessContactSettings() {
  return getOrSetCache(
    "site_settings",
    "business_contact",
    async () =>
      withDbFallback(
        async (pool) => {
          const [rows] = await pool.execute(
            `SELECT \`setting_value_json\` FROM ${tableName("site_settings")}
             WHERE \`setting_key\` = 'business_contact' LIMIT 1`
          );
          if (!rows[0]) return buildDefaultBusinessContact();
          const parsed = safeJsonParse(rows[0].setting_value_json, {});
          return normalizeBusinessContact(parsed);
        },
        () => buildDefaultBusinessContact()
      ),
    HEAVY_CACHE_TTL_MS
  );
}

export async function getPublicValuationCatalog() {
  return getOrSetCache(
    "valuation_catalog",
    "public_dropdowns",
    async () =>
      withDbFallback(
        async (pool) => {
          const [makeRows] = await pool.execute(
            `SELECT * FROM ${tableName("valuation_makes")}
             WHERE \`is_active\` = 1
             ORDER BY \`sort_order\` ASC, \`make_name\` ASC`
          );

          const [cfgRows] = await pool.execute(
            `SELECT \`setting_value_json\` FROM ${tableName("site_settings")}
             WHERE \`setting_key\` = 'valuation_config' LIMIT 1`
          );

          const parsedCfg = cfgRows[0]
            ? safeJsonParse(cfgRows[0].setting_value_json, {})
            : {};
          const valSettings = normalizeValuationSettings(parsedCfg);

          const makesModels = {};
          if (makeRows.length > 0) {
            for (const row of makeRows) {
              const mapped = mapMakeRow(row);
              if (mapped.makeName) {
                makesModels[mapped.makeName] = mapped.models;
              }
            }
          } else {
            Object.assign(makesModels, CAR_MAKES_MODELS);
          }

          return {
            makesModels,
            makesList: Object.keys(makesModels),
            ...valSettings,
          };
        },
        () => {
          const valSettings = normalizeValuationSettings({});
          return {
            makesModels: CAR_MAKES_MODELS,
            makesList: Object.keys(CAR_MAKES_MODELS),
            ...valSettings,
          };
        }
      ),
    HEAVY_CACHE_TTL_MS
  );
}

export async function getCombinedPublicSiteConfig() {
  const [contact, valuation] = await Promise.all([
    getBusinessContactSettings(),
    getPublicValuationCatalog(),
  ]);
  return { contact, valuation };
}

// ============================================================================
// ADMIN MUTATIONS (Instant `0 ms` Cache Invalidation)
// ============================================================================

export async function updateBusinessContactSettings(payload = {}) {
  const normalized = normalizeBusinessContact(payload);
  const pool = getPool();

  await pool.execute(
    `INSERT INTO ${tableName("site_settings")} (\`setting_key\`, \`setting_value_json\`)
     VALUES ('business_contact', ?)
     ON DUPLICATE KEY UPDATE \`setting_value_json\` = VALUES(\`setting_value_json\`)`,
    [JSON.stringify(normalized)]
  );

  invalidateCacheTag("site_settings");
  invalidateCacheTag("dashboard");
  return normalized;
}

export async function getAdminValuationConfig() {
  const pool = getPool();
  const [rows] = await pool.execute(
    `SELECT \`setting_value_json\` FROM ${tableName("site_settings")}
     WHERE \`setting_key\` = 'valuation_config' LIMIT 1`
  );
  const parsed = rows[0] ? safeJsonParse(rows[0].setting_value_json, {}) : {};
  return normalizeValuationSettings(parsed);
}

export async function updateValuationConfig(payload = {}) {
  const normalized = normalizeValuationSettings(payload);
  const pool = getPool();

  await pool.execute(
    `INSERT INTO ${tableName("site_settings")} (\`setting_key\`, \`setting_value_json\`)
     VALUES ('valuation_config', ?)
     ON DUPLICATE KEY UPDATE \`setting_value_json\` = VALUES(\`setting_value_json\`)`,
    [
      JSON.stringify({
        yearStart: normalized.yearStart,
        yearEnd: normalized.yearEnd,
        emirates: normalized.emirates,
      }),
    ]
  );

  invalidateCacheTag("valuation_catalog");
  invalidateCacheTag("dashboard");
  return normalized;
}

export async function listAdminValuationMakes() {
  const pool = getPool();
  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("valuation_makes")}
     ORDER BY \`sort_order\` ASC, \`make_name\` ASC`
  );
  return rows.map(mapMakeRow);
}

export async function createValuationMake(payload = {}) {
  const makeName = String(payload.makeName || "").trim();
  if (!makeName) {
    throw new Error("Car make name is required.");
  }

  const models = Array.isArray(payload.models)
    ? Array.from(
        new Set(
          payload.models.map((m) => String(m || "").trim()).filter(Boolean)
        )
      )
    : [];
  const isActive = payload.isActive === false ? 0 : 1;
  const sortOrder = Number.isFinite(Number(payload.sortOrder))
    ? Number(payload.sortOrder)
    : 50;

  const pool = getPool();
  const [result] = await pool.execute(
    `INSERT INTO ${tableName("valuation_makes")} (
      \`make_name\`, \`models_json\`, \`is_active\`, \`sort_order\`
    ) VALUES (?, ?, ?, ?)`,
    [makeName.slice(0, 100), JSON.stringify(models), isActive, sortOrder]
  );

  invalidateCacheTag("valuation_catalog");
  invalidateCacheTag("dashboard");

  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("valuation_makes")} WHERE \`id\` = ? LIMIT 1`,
    [result.insertId]
  );
  return mapMakeRow(rows[0]);
}

export async function updateValuationMake(id, payload = {}) {
  const numericId = Number(id);
  const makeName = String(payload.makeName || "").trim();
  if (!makeName) {
    throw new Error("Car make name is required.");
  }

  const models = Array.isArray(payload.models)
    ? Array.from(
        new Set(
          payload.models.map((m) => String(m || "").trim()).filter(Boolean)
        )
      )
    : [];
  const isActive = payload.isActive === false ? 0 : 1;
  const sortOrder = Number.isFinite(Number(payload.sortOrder))
    ? Number(payload.sortOrder)
    : 0;

  const pool = getPool();
  await pool.execute(
    `UPDATE ${tableName("valuation_makes")} SET
      \`make_name\` = ?, \`models_json\` = ?, \`is_active\` = ?, \`sort_order\` = ?
     WHERE \`id\` = ?`,
    [
      makeName.slice(0, 100),
      JSON.stringify(models),
      isActive,
      sortOrder,
      numericId,
    ]
  );

  invalidateCacheTag("valuation_catalog");
  invalidateCacheTag("dashboard");

  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("valuation_makes")} WHERE \`id\` = ? LIMIT 1`,
    [numericId]
  );
  return mapMakeRow(rows[0]);
}

export async function deleteValuationMake(id) {
  const pool = getPool();
  const [result] = await pool.execute(
    `DELETE FROM ${tableName("valuation_makes")} WHERE \`id\` = ?`,
    [Number(id)]
  );
  invalidateCacheTag("valuation_catalog");
  invalidateCacheTag("dashboard");
  return result.affectedRows > 0;
}

