import { Router } from "express";
import { requireAdminAuth } from "../middleware/auth.js";
import {
  getPublicFaqs,
  getHomeFaqs,
  getSellPageFaqs,
  listAdminFaqs,
  createFaq,
  updateFaq,
  patchFaqFlags,
  deleteFaq,
} from "../../src/lib/repositories/faqsRepo.js";

export const publicFaqsRouter = Router();
export const adminFaqsRouter = Router();

// --- Heavily Cached Public FAQs (`24h` RAM + Browser SWR Cache) ---
publicFaqsRouter.get("/", async (req, res) => {
  res.setHeader(
    "Cache-Control",
    "public, max-age=300, stale-while-revalidate=3600"
  );

  const placement = String(req.query.placement || "all").toLowerCase();
  if (placement === "home") {
    const faqs = await getHomeFaqs(Number(req.query.limit) || 6);
    return res.json({ faqs });
  }
  if (placement === "sell") {
    const faqs = await getSellPageFaqs(Number(req.query.limit) || 6);
    return res.json({ faqs });
  }

  const faqs = await getPublicFaqs();
  return res.json({ faqs });
});

// --- Admin FAQs Management (`/api/admin/faqs/*`) ---
adminFaqsRouter.use(requireAdminAuth);

adminFaqsRouter.get("/", async (_req, res) => {
  const faqs = await listAdminFaqs();
  return res.json({ faqs });
});

adminFaqsRouter.post("/", async (req, res) => {
  try {
    const faq = await createFaq(req.body || {});
    return res.status(201).json({ faq });
  } catch (err) {
    return res.status(400).json({ error: err.message });
  }
});

adminFaqsRouter.put("/:id", async (req, res) => {
  try {
    const faq = await updateFaq(req.params.id, req.body || {});
    if (!faq) return res.status(404).json({ error: "FAQ not found." });
    return res.json({ faq });
  } catch (err) {
    return res.status(400).json({ error: err.message });
  }
});

adminFaqsRouter.patch("/:id", async (req, res) => {
  const faq = await patchFaqFlags(req.params.id, req.body || {});
  if (!faq) return res.status(404).json({ error: "FAQ not found." });
  return res.json({ faq });
});

adminFaqsRouter.delete("/:id", async (req, res) => {
  const deleted = await deleteFaq(req.params.id);
  if (!deleted) return res.status(404).json({ error: "FAQ not found." });
  return res.json({ ok: true });
});

