import { getPool, tableName } from "../db.js";
import {
  getOrSetCache,
  invalidateCacheTag,
  getCacheStats,
} from "../cache.js";
import { sendLeadNotificationEmail } from "../mailer.js";

const VALID_LEAD_TYPES = ["valuation", "contact"];
const VALID_LEAD_STATUSES = [
  "new",
  "contacted",
  "booked",
  "purchased",
  "archived",
];

function mapLeadRow(row) {
  if (!row) return null;
  return {
    id: Number(row.id),
    leadType: row.lead_type,
    fullName: row.full_name,
    phone: row.phone,
    email: row.email || "",
    carMake: row.car_make || "",
    carModel: row.car_model || "",
    carYear: row.car_year || "",
    mileageKm: row.mileage_km || "",
    emirate: row.emirate || "",
    subject: row.subject || "",
    message: row.message || "",
    status: row.status || "new",
    emailNotified: Boolean(row.email_notified),
    adminNotes: row.admin_notes || "",
    createdAt: row.created_at,
    updatedAt: row.updated_at,
  };
}

export async function createLead(payload = {}) {
  const leadType = VALID_LEAD_TYPES.includes(payload.leadType)
    ? payload.leadType
    : "valuation";
  const fullName = String(payload.fullName || payload.name || "").trim();
  const phone = String(payload.phone || "").trim();

  if (!fullName || !phone) {
    throw new Error("Full name and phone number are required.");
  }

  const normalized = {
    leadType,
    fullName: fullName.slice(0, 160),
    phone: phone.slice(0, 60),
    email: String(payload.email || "").trim().slice(0, 190),
    carMake: String(payload.carMake || payload.make || "").trim().slice(0, 80),
    carModel: String(payload.carModel || payload.model || "").trim().slice(0, 100),
    carYear: String(payload.carYear || payload.year || "").trim().slice(0, 16),
    mileageKm: String(payload.mileageKm || payload.mileage || "")
      .trim()
      .slice(0, 40),
    emirate: String(payload.emirate || "").trim().slice(0, 80),
    subject: String(payload.subject || "").trim().slice(0, 200),
    message: String(payload.message || "").trim().slice(0, 4000) || null,
  };

  const pool = getPool();
  const [result] = await pool.execute(
    `INSERT INTO ${tableName("leads")} (
      \`lead_type\`, \`full_name\`, \`phone\`, \`email\`,
      \`car_make\`, \`car_model\`, \`car_year\`, \`mileage_km\`,
      \`emirate\`, \`subject\`, \`message\`, \`status\`, \`email_notified\`
    ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'new', 0)`,
    [
      normalized.leadType,
      normalized.fullName,
      normalized.phone,
      normalized.email,
      normalized.carMake,
      normalized.carModel,
      normalized.carYear,
      normalized.mileageKm,
      normalized.emirate,
      normalized.subject,
      normalized.message,
    ]
  );

  const insertedId = result.insertId;
  const emailResult = await sendLeadNotificationEmail(normalized);

  if (emailResult.sent) {
    await pool.execute(
      `UPDATE ${tableName("leads")} SET \`email_notified\` = 1 WHERE \`id\` = ?`,
      [insertedId]
    );
  }

  invalidateCacheTag("dashboard");

  return getAdminLeadById(insertedId);
}

export async function getAdminLeadById(id) {
  const pool = getPool();
  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("leads")} WHERE \`id\` = ? LIMIT 1`,
    [Number(id)]
  );
  return mapLeadRow(rows[0]);
}

export async function listAdminLeads({
  type = "all",
  status = "all",
  search = "",
} = {}) {
  const pool = getPool();
  const conditions = [];
  const params = [];

  if (type && type !== "all" && VALID_LEAD_TYPES.includes(type)) {
    conditions.push("`lead_type` = ?");
    params.push(type);
  }

  if (status && status !== "all" && VALID_LEAD_STATUSES.includes(status)) {
    conditions.push("`status` = ?");
    params.push(status);
  }

  const trimmedSearch = String(search || "").trim();
  if (trimmedSearch) {
    conditions.push(
      "(`full_name` LIKE ? OR `phone` LIKE ? OR `email` LIKE ? OR `car_make` LIKE ? OR `car_model` LIKE ?)"
    );
    const likeTerm = `%${trimmedSearch}%`;
    params.push(likeTerm, likeTerm, likeTerm, likeTerm, likeTerm);
  }

  const whereSql =
    conditions.length > 0 ? `WHERE ${conditions.join(" AND ")}` : "";

  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("leads")}
     ${whereSql}
     ORDER BY \`id\` DESC
     LIMIT 300`,
    params
  );

  return rows.map(mapLeadRow);
}

export async function updateLeadStatus(id, patch = {}) {
  const numericId = Number(id);
  const pool = getPool();
  const updates = [];
  const params = [];

  if (patch.status !== undefined && VALID_LEAD_STATUSES.includes(patch.status)) {
    updates.push("`status` = ?");
    params.push(patch.status);
  }

  if (patch.adminNotes !== undefined) {
    updates.push("`admin_notes` = ?");
    params.push(String(patch.adminNotes || "").trim() || null);
  }

  if (updates.length > 0) {
    params.push(numericId);
    await pool.execute(
      `UPDATE ${tableName("leads")} SET ${updates.join(", ")} WHERE \`id\` = ?`,
      params
    );
  }

  invalidateCacheTag("dashboard");
  return getAdminLeadById(numericId);
}

export async function deleteLead(id) {
  const pool = getPool();
  const [result] = await pool.execute(
    `DELETE FROM ${tableName("leads")} WHERE \`id\` = ?`,
    [Number(id)]
  );
  invalidateCacheTag("dashboard");
  return result.affectedRows > 0;
}

export async function getDashboardOverview() {
  const counts = await getOrSetCache(
    "dashboard",
    "summary_counts",
    async () => {
      const pool = getPool();

      const [[carCounts]] = await pool.query(
        `SELECT
          SUM(CASE WHEN \`status\` = 'available' THEN 1 ELSE 0 END) AS availableCars,
          SUM(CASE WHEN \`status\` = 'reserved' THEN 1 ELSE 0 END) AS reservedCars,
          SUM(CASE WHEN \`status\` = 'sold' THEN 1 ELSE 0 END) AS soldCars
         FROM ${tableName("cars")}`
      );

      const [[blogCounts]] = await pool.query(
        `SELECT
          SUM(CASE WHEN \`status\` = 'published' THEN 1 ELSE 0 END) AS publishedBlogs,
          SUM(CASE WHEN \`status\` = 'draft' THEN 1 ELSE 0 END) AS draftBlogs
         FROM ${tableName("blog_posts")}`
      );

      const [[reviewCounts]] = await pool.query(
        `SELECT
          SUM(CASE WHEN \`status\` = 'pending' THEN 1 ELSE 0 END) AS pendingReviews,
          SUM(CASE WHEN \`status\` = 'approved' THEN 1 ELSE 0 END) AS approvedReviews
         FROM ${tableName("reviews")}`
      );

      const [[leadCounts]] = await pool.query(
        `SELECT
          SUM(CASE WHEN \`status\` = 'new' THEN 1 ELSE 0 END) AS newLeads,
          COUNT(*) AS totalLeads
         FROM ${tableName("leads")}`
      );

      const [recentLeadRows] = await pool.query(
        `SELECT * FROM ${tableName("leads")}
         ORDER BY \`id\` DESC
         LIMIT 6`
      );

      let activeFaqs = 0;
      let activeMakes = 0;
      try {
        const [[faqRow]] = await pool.query(
          `SELECT COUNT(*) AS cnt FROM ${tableName("faqs")} WHERE \`is_active\` = 1`
        );
        activeFaqs = Number(faqRow?.cnt) || 0;
      } catch {
        activeFaqs = 0;
      }

      try {
        const [[makeRow]] = await pool.query(
          `SELECT COUNT(*) AS cnt FROM ${tableName("valuation_makes")} WHERE \`is_active\` = 1`
        );
        activeMakes = Number(makeRow?.cnt) || 0;
      } catch {
        activeMakes = 0;
      }

      return {
        availableCars: Number(carCounts?.availableCars) || 0,
        reservedCars: Number(carCounts?.reservedCars) || 0,
        soldCars: Number(carCounts?.soldCars) || 0,
        publishedBlogs: Number(blogCounts?.publishedBlogs) || 0,
        draftBlogs: Number(blogCounts?.draftBlogs) || 0,
        pendingReviews: Number(reviewCounts?.pendingReviews) || 0,
        approvedReviews: Number(reviewCounts?.approvedReviews) || 0,
        newLeads: Number(leadCounts?.newLeads) || 0,
        totalLeads: Number(leadCounts?.totalLeads) || 0,
        activeFaqs,
        activeMakes,
        recentLeads: recentLeadRows.map(mapLeadRow),
      };
    },
    15_000
  );

  return {
    ...counts,
    cacheStats: getCacheStats(),
  };
}

