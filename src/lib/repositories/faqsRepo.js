import { getPool, tableName, withDbFallback } from "../db.js";
import {
  getOrSetCache,
  invalidateCacheTag,
  HEAVY_CACHE_TTL_MS,
} from "../cache.js";
import { HOME_FAQS } from "../../data/carsData.js";
import {
  ALL_FAQS_DATA,
  SELL_YOUR_CAR_DATA,
} from "../../data/sitePagesData.js";

export function buildSeedFaqsList() {
  const combined = [];
  const seenQuestions = new Set();

  // 1. Homepage FAQs (pinned to Home)
  HOME_FAQS.forEach((item, idx) => {
    const norm = item.question.trim().toLowerCase();
    seenQuestions.add(norm);
    combined.push({
      legacyKey: `faq-home-${idx + 1}`,
      category: "Process & Valuation",
      question: item.question.trim(),
      answer: item.answer.trim(),
      showOnHome: true,
      showOnSellPage: false,
      isActive: true,
      sortOrder: idx + 1,
    });
  });

  // 2. Sell Your Car Page FAQs (pinned to Sell Page)
  (SELL_YOUR_CAR_DATA.pageFaqs || []).forEach((item, idx) => {
    const norm = item.question.trim().toLowerCase();
    const existing = combined.find(
      (f) => f.question.toLowerCase() === norm
    );
    if (existing) {
      existing.showOnSellPage = true;
      return;
    }
    seenQuestions.add(norm);
    combined.push({
      legacyKey: `faq-sell-${idx + 1}`,
      category: "Selling Your Car",
      question: item.question.trim(),
      answer: item.answer.trim(),
      showOnHome: false,
      showOnSellPage: true,
      isActive: true,
      sortOrder: 10 + idx,
    });
  });

  // 3. Full FAQ Archive Page Items
  ALL_FAQS_DATA.forEach((item, idx) => {
    const norm = item.question.trim().toLowerCase();
    const existing = combined.find(
      (f) => f.question.toLowerCase() === norm
    );
    if (existing) {
      if (item.category) existing.category = item.category;
      return;
    }
    if (seenQuestions.has(norm)) return;
    seenQuestions.add(norm);
    combined.push({
      legacyKey: `faq-main-${idx + 1}`,
      category: item.category || "Process & Valuation",
      question: item.question.trim(),
      answer: item.answer.trim(),
      showOnHome: false,
      showOnSellPage: false,
      isActive: true,
      sortOrder: 30 + idx,
    });
  });

  return combined;
}

function isDisallowedNonRunnerFaq(row) {
  const q = String(row?.question || "").toLowerCase();
  return (
    row?.legacy_key === "wp-faq-non-runner" ||
    q.includes("non-runner") ||
    q.includes("non-running") ||
    (q.includes("damaged") && q.includes("buy"))
  );
}

function sanitizeFaqAnswerText(question, answer) {
  const qLower = String(question || "").trim().toLowerCase();
  const ans = String(answer || "");
  if (
    qLower === "do you buy all types of cars?" &&
    /damaged|non-?runn/i.test(ans)
  ) {
    return "We specialize in 2018–2026 GCC-spec vehicles in good working condition, while also evaluating imported specification cars, bank-financed vehicles, and corporate fleet cars upon inspection.";
  }
  return ans
    .replace(/,?\s*(?:and\s+)?damaged\s+or\s+non-?running\s+vehicles?/gi, "")
    .replace(/,?\s*damaged,?\s*or\s+a?\s*non-?runners?/gi, "");
}

function mapFaqRow(row) {
  if (!row || isDisallowedNonRunnerFaq(row)) return null;
  return {
    id: Number(row.id),
    category: row.category || "Process & Valuation",
    question: row.question,
    answer: sanitizeFaqAnswerText(row.question, row.answer),
    showOnHome: Boolean(row.show_on_home),
    showOnSellPage: Boolean(row.show_on_sell_page),
    isActive: Boolean(row.is_active),
    sortOrder: Number(row.sort_order) || 0,
    createdAt: row.created_at || null,
    updatedAt: row.updated_at || null,
  };
}

// ============================================================================
// PUBLIC READS (Heavily Cached in RAM for 24 Hours — Zero DB Load)
// ============================================================================

export async function getPublicFaqs() {
  return getOrSetCache(
    "faqs",
    "active_all",
    async () =>
      withDbFallback(
        async (pool) => {
          const [rows] = await pool.execute(
            `SELECT * FROM ${tableName("faqs")}
             WHERE \`is_active\` = 1
             ORDER BY \`sort_order\` ASC, \`id\` ASC`
          );
          return rows.map(mapFaqRow).filter(Boolean);
        },
        () =>
          buildSeedFaqsList().map((item, idx) => ({
            id: idx + 1,
            ...item,
          }))
      ),
    HEAVY_CACHE_TTL_MS
  );
}

export async function getHomeFaqs(limit = 6) {
  const all = await getPublicFaqs();
  const pinned = all.filter((f) => f.showOnHome);
  return (pinned.length > 0 ? pinned : all).slice(0, limit);
}

export async function getSellPageFaqs(limit = 6) {
  const all = await getPublicFaqs();
  const pinned = all.filter((f) => f.showOnSellPage);
  return (pinned.length > 0 ? pinned : all).slice(0, limit);
}

// ============================================================================
// ADMIN CRUD (Instant `0 ms` Cache Invalidation on Write)
// ============================================================================

export async function listAdminFaqs() {
  const pool = getPool();
  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("faqs")}
     ORDER BY \`sort_order\` ASC, \`id\` ASC`
  );
  return rows.map(mapFaqRow).filter(Boolean);
}

export async function createFaq(payload = {}) {
  const question = String(payload.question || "").trim();
  const answer = String(payload.answer || "").trim();
  if (!question || !answer) {
    throw new Error("Both question and answer are required.");
  }

  const category =
    String(payload.category || "Process & Valuation").trim().slice(0, 100);
  const showOnHome = payload.showOnHome ? 1 : 0;
  const showOnSellPage = payload.showOnSellPage ? 1 : 0;
  const isActive = payload.isActive === false ? 0 : 1;
  const sortOrder = Number.isFinite(Number(payload.sortOrder))
    ? Number(payload.sortOrder)
    : 50;

  const pool = getPool();
  const [result] = await pool.execute(
    `INSERT INTO ${tableName("faqs")} (
      \`category\`, \`question\`, \`answer\`,
      \`show_on_home\`, \`show_on_sell_page\`, \`is_active\`, \`sort_order\`
    ) VALUES (?, ?, ?, ?, ?, ?, ?)`,
    [
      category,
      question.slice(0, 320),
      answer,
      showOnHome,
      showOnSellPage,
      isActive,
      sortOrder,
    ]
  );

  invalidateCacheTag("faqs");
  invalidateCacheTag("dashboard");

  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("faqs")} WHERE \`id\` = ? LIMIT 1`,
    [result.insertId]
  );
  return mapFaqRow(rows[0]);
}

export async function updateFaq(id, payload = {}) {
  const numericId = Number(id);
  const question = String(payload.question || "").trim();
  const answer = String(payload.answer || "").trim();
  if (!question || !answer) {
    throw new Error("Both question and answer are required.");
  }

  const category =
    String(payload.category || "Process & Valuation").trim().slice(0, 100);
  const showOnHome = payload.showOnHome ? 1 : 0;
  const showOnSellPage = payload.showOnSellPage ? 1 : 0;
  const isActive = payload.isActive === false ? 0 : 1;
  const sortOrder = Number.isFinite(Number(payload.sortOrder))
    ? Number(payload.sortOrder)
    : 0;

  const pool = getPool();
  await pool.execute(
    `UPDATE ${tableName("faqs")} SET
      \`category\` = ?, \`question\` = ?, \`answer\` = ?,
      \`show_on_home\` = ?, \`show_on_sell_page\` = ?, \`is_active\` = ?, \`sort_order\` = ?
     WHERE \`id\` = ?`,
    [
      category,
      question.slice(0, 320),
      answer,
      showOnHome,
      showOnSellPage,
      isActive,
      sortOrder,
      numericId,
    ]
  );

  invalidateCacheTag("faqs");
  invalidateCacheTag("dashboard");

  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("faqs")} WHERE \`id\` = ? LIMIT 1`,
    [numericId]
  );
  return mapFaqRow(rows[0]);
}

export async function patchFaqFlags(id, patch = {}) {
  const numericId = Number(id);
  const pool = getPool();
  const updates = [];
  const params = [];

  if (patch.showOnHome !== undefined) {
    updates.push("`show_on_home` = ?");
    params.push(patch.showOnHome ? 1 : 0);
  }
  if (patch.showOnSellPage !== undefined) {
    updates.push("`show_on_sell_page` = ?");
    params.push(patch.showOnSellPage ? 1 : 0);
  }
  if (patch.isActive !== undefined) {
    updates.push("`is_active` = ?");
    params.push(patch.isActive ? 1 : 0);
  }
  if (patch.sortOrder !== undefined && Number.isFinite(Number(patch.sortOrder))) {
    updates.push("`sort_order` = ?");
    params.push(Number(patch.sortOrder));
  }

  if (updates.length > 0) {
    params.push(numericId);
    await pool.execute(
      `UPDATE ${tableName("faqs")} SET ${updates.join(", ")} WHERE \`id\` = ?`,
      params
    );
  }

  invalidateCacheTag("faqs");
  invalidateCacheTag("dashboard");

  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("faqs")} WHERE \`id\` = ? LIMIT 1`,
    [numericId]
  );
  return mapFaqRow(rows[0]);
}

export async function deleteFaq(id) {
  const pool = getPool();
  const [result] = await pool.execute(
    `DELETE FROM ${tableName("faqs")} WHERE \`id\` = ?`,
    [Number(id)]
  );
  invalidateCacheTag("faqs");
  invalidateCacheTag("dashboard");
  return result.affectedRows > 0;
}

