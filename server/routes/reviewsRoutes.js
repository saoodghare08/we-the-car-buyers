import { Router } from "express";
import {
  requireAdminAuth,
  createRateLimiter,
} from "../middleware/auth.js";
import { isDbConfigured } from "../../src/lib/db.js";
import {
  getApprovedReviews,
  submitPublicReview,
  listAdminReviews,
  createAdminReview,
  updateReviewModeration,
  deleteReview,
} from "../../src/lib/repositories/reviewsRepo.js";
import {
  parsePublicReviewMultipart,
  safeUnlinkFile,
  cleanupReviewUploadUrls,
} from "./uploadRoutes.js";

export const publicReviewsRouter = Router();
export const adminReviewsRouter = Router();

const publicReviewLimiter = createRateLimiter({
  windowMs: 15 * 60 * 1000,
  max: 8,
  message: "Too many review submissions. Please wait a few minutes.",
});

// --- Public Reviews Endpoints ---
publicReviewsRouter.get("/", async (req, res) => {
  const reviews = await getApprovedReviews(req.query.limit || 50);
  return res.json({ reviews });
});

publicReviewsRouter.post(
  "/",
  publicReviewLimiter,
  parsePublicReviewMultipart,
  async (req, res) => {
    const uploadedFiles = Array.isArray(req.files) ? req.files : [];
    const cleanupTempUploads = () => {
      for (const file of uploadedFiles) {
        safeUnlinkFile(file.path);
      }
    };

    // Hidden honeypot trap to drop automated spam bots silently (without leaving files on disk)
    if (req.body?.website) {
      cleanupTempUploads();
      return res.status(201).json({ ok: true, status: "pending" });
    }

    const combinedText = `${req.body?.title || ""} ${req.body?.review || ""}`;
    if (/https?:\/\/|www\./i.test(combinedText)) {
      cleanupTempUploads();
      return res.status(400).json({
        error: "External website links are not permitted in customer reviews.",
      });
    }

    const uploadedImageUrls = uploadedFiles.map(
      (file) => `/uploads/reviews/${file.filename}`
    );
    const bodyImages = Array.isArray(req.body?.images) ? req.body.images : [];
    const mergedImages =
      uploadedImageUrls.length > 0 ? uploadedImageUrls : bodyImages;

    if (!isDbConfigured() && process.env.NODE_ENV !== "production") {
      return res.status(201).json({
        ok: true,
        status: "pending",
        images: mergedImages,
        demoMode: true,
      });
    }

    try {
      const saved = await submitPublicReview({
        ...(req.body || {}),
        images: mergedImages,
      });
      return res.status(201).json({ ok: true, ...saved });
    } catch (err) {
      cleanupTempUploads();
      return res.status(400).json({ error: err.message });
    }
  }
);

// --- Admin Reviews Moderation Endpoints (`/api/admin/reviews/*`) ---
adminReviewsRouter.use(requireAdminAuth);

adminReviewsRouter.get("/", async (req, res) => {
  const reviews = await listAdminReviews({
    status: req.query.status || "all",
  });
  return res.json({ reviews });
});

adminReviewsRouter.post("/", async (req, res) => {
  try {
    const review = await createAdminReview(req.body || {});
    return res.status(201).json({ review });
  } catch (err) {
    return res.status(400).json({ error: err.message });
  }
});

adminReviewsRouter.patch("/:id", async (req, res) => {
  const { review, removedImages } = await updateReviewModeration(
    req.params.id,
    req.body || {}
  );
  if (!review) {
    return res.status(404).json({ error: "Review not found." });
  }
  if (removedImages?.length > 0) {
    cleanupReviewUploadUrls(removedImages);
  }
  return res.json({ review });
});

adminReviewsRouter.delete("/:id", async (req, res) => {
  const { deleted, removedImages } = await deleteReview(req.params.id);
  if (!deleted) {
    return res.status(404).json({ error: "Review not found." });
  }
  if (removedImages?.length > 0) {
    cleanupReviewUploadUrls(removedImages);
  }
  return res.json({ ok: true });
});
