import { Router } from "express";
import { requireAdminAuth } from "../middleware/auth.js";
import {
  getCombinedPublicSiteConfig,
  getBusinessContactSettings,
  updateBusinessContactSettings,
  getAdminValuationConfig,
  updateValuationConfig,
  listAdminValuationMakes,
  createValuationMake,
  updateValuationMake,
  deleteValuationMake,
} from "../../src/lib/repositories/settingsRepo.js";

export const publicSiteConfigRouter = Router();
export const adminSettingsRouter = Router();
export const adminValuationMakesRouter = Router();

// --- Heavily Cached Public Site Config (`24h` V8 Server RAM Cache; `no-cache` HTTP so Admin edits reflect on next refresh) ---
publicSiteConfigRouter.get("/", async (_req, res) => {
  res.setHeader("Cache-Control", "no-cache");
  const config = await getCombinedPublicSiteConfig();
  return res.json(config);
});

// --- Admin Site Settings (`/api/admin/settings/*`) ---
adminSettingsRouter.use(requireAdminAuth);

adminSettingsRouter.get("/", async (_req, res) => {
  const [contact, valuationConfig] = await Promise.all([
    getBusinessContactSettings(),
    getAdminValuationConfig(),
  ]);
  return res.json({ contact, valuationConfig });
});

adminSettingsRouter.put("/contact", async (req, res) => {
  try {
    const contact = await updateBusinessContactSettings(req.body || {});
    return res.json({ contact });
  } catch (err) {
    return res.status(400).json({ error: err.message });
  }
});

adminSettingsRouter.put("/valuation", async (req, res) => {
  try {
    const valuationConfig = await updateValuationConfig(req.body || {});
    return res.json({ valuationConfig });
  } catch (err) {
    return res.status(400).json({ error: err.message });
  }
});

// --- Admin Valuation Makes & Models (`/api/admin/valuation-makes/*`) ---
adminValuationMakesRouter.use(requireAdminAuth);

adminValuationMakesRouter.get("/", async (_req, res) => {
  const makes = await listAdminValuationMakes();
  return res.json({ makes });
});

adminValuationMakesRouter.post("/", async (req, res) => {
  try {
    const make = await createValuationMake(req.body || {});
    return res.status(201).json({ make });
  } catch (err) {
    if (err.code === "ER_DUP_ENTRY") {
      return res
        .status(409)
        .json({ error: "A car make with that name already exists." });
    }
    return res.status(400).json({ error: err.message });
  }
});

adminValuationMakesRouter.put("/:id", async (req, res) => {
  try {
    const make = await updateValuationMake(req.params.id, req.body || {});
    if (!make) return res.status(404).json({ error: "Car make not found." });
    return res.json({ make });
  } catch (err) {
    if (err.code === "ER_DUP_ENTRY") {
      return res
        .status(409)
        .json({ error: "Another car make already uses that name." });
    }
    return res.status(400).json({ error: err.message });
  }
});

adminValuationMakesRouter.delete("/:id", async (req, res) => {
  const deleted = await deleteValuationMake(req.params.id);
  if (!deleted) return res.status(404).json({ error: "Car make not found." });
  return res.json({ ok: true });
});

