import { Router } from "express";
import {
  requireAdminAuth,
  createRateLimiter,
} from "../middleware/auth.js";
import { isDbConfigured } from "../../src/lib/db.js";
import {
  createLead,
  listAdminLeads,
  updateLeadStatus,
  deleteLead,
} from "../../src/lib/repositories/leadsRepo.js";

export const publicLeadsRouter = Router();
export const adminLeadsRouter = Router();

const publicLeadLimiter = createRateLimiter({
  windowMs: 15 * 60 * 1000,
  max: 12,
  message: "Too many inquiries submitted from this IP. Please call us directly.",
});

// --- Public Lead Submission (`POST /api/leads`) ---
publicLeadsRouter.post("/", publicLeadLimiter, async (req, res) => {
  // Hidden honeypot trap for bots
  if (req.body?.website) {
    return res.status(201).json({ ok: true });
  }

  const leadType = req.body?.leadType === "contact" ? "contact" : "valuation";
  const fullName = String(req.body?.fullName || req.body?.name || "").trim();
  const phone = String(req.body?.phone || "").trim();
  const email = String(req.body?.email || "").trim();

  if (
    !fullName ||
    (leadType === "valuation" && phone.replace(/\D/g, "").length < 7) ||
    (leadType === "contact" && !email && phone.replace(/\D/g, "").length < 7)
  ) {
    return res.status(400).json({
      error: "Please provide your full name and valid contact details.",
    });
  }

  if (!isDbConfigured() && process.env.NODE_ENV !== "production") {
    return res.status(201).json({
      ok: true,
      demoMode: true,
    });
  }

  try {
    const lead = await createLead(req.body || {});
    return res.status(201).json({
      ok: true,
      leadId: lead?.id || null,
      emailNotified: Boolean(lead?.emailNotified),
    });
  } catch (err) {
    return res.status(400).json({ error: err.message });
  }
});

// --- Admin Leads Inbox (`/api/admin/leads/*`) ---
adminLeadsRouter.use(requireAdminAuth);

adminLeadsRouter.get("/", async (req, res) => {
  const leads = await listAdminLeads({
    type: req.query.type || "all",
    status: req.query.status || "all",
    search: req.query.search || "",
  });
  return res.json({ leads });
});

adminLeadsRouter.patch("/:id", async (req, res) => {
  const lead = await updateLeadStatus(req.params.id, req.body || {});
  if (!lead) {
    return res.status(404).json({ error: "Lead not found." });
  }
  return res.json({ lead });
});

adminLeadsRouter.delete("/:id", async (req, res) => {
  const deleted = await deleteLead(req.params.id);
  if (!deleted) {
    return res.status(404).json({ error: "Lead not found." });
  }
  return res.json({ ok: true });
});

