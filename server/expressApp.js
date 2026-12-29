import express from "express";
import cookieParser from "cookie-parser";
import { checkDbHealth, isDbConfigured } from "../src/lib/db.js";
import { isSmtpConfigured } from "../src/lib/mailer.js";
import { clearAllCache, getCacheStats } from "../src/lib/cache.js";
import { getDashboardOverview } from "../src/lib/repositories/leadsRepo.js";
import { getPublicCars } from "../src/lib/repositories/carsRepo.js";
import { getPublishedBlogs } from "../src/lib/repositories/blogsRepo.js";
import { getApprovedReviews } from "../src/lib/repositories/reviewsRepo.js";
import { triggerDamagedNonRunnerCleanupOnce } from "../src/lib/migrations/removeDamagedNonRunnerContent.js";
import { requireAdminAuth } from "./middleware/auth.js";
import authRoutes from "./routes/authRoutes.js";
import { publicCarsRouter, adminCarsRouter } from "./routes/carsRoutes.js";
import { publicBlogsRouter, adminBlogsRouter } from "./routes/blogsRoutes.js";
import {
  publicReviewsRouter,
  adminReviewsRouter,
} from "./routes/reviewsRoutes.js";
import { publicLeadsRouter, adminLeadsRouter } from "./routes/leadsRoutes.js";
import { publicFaqsRouter, adminFaqsRouter } from "./routes/faqsRoutes.js";
import {
  publicSiteConfigRouter,
  adminSettingsRouter,
  adminValuationMakesRouter,
} from "./routes/settingsRoutes.js";
import uploadRoutes, {
  ensureUploadDirectories,
} from "./routes/uploadRoutes.js";

export function configureExpressApp(app = express()) {
  app.disable("x-powered-by");
  app.set("trust proxy", 1);

  // Automatically remove legacy damaged/non-runner FAQs & blog claims from live MySQL once on boot
  triggerDamagedNonRunnerCleanupOnce();

  // Serve persistent uploaded car/blog images directly from UPLOAD_DIR
  const uploadRoot = ensureUploadDirectories();
  app.use(
    "/uploads",
    express.static(uploadRoot, {
      maxAge: "365d",
      immutable: true,
      index: false,
    })
  );

  // Scoped API Router (`/api/*`) so body/cookie parsers only run on API endpoints
  const api = express.Router();
  api.use(cookieParser());
  api.use(express.json({ limit: "2mb" }));
  api.use(express.urlencoded({ extended: true, limit: "2mb" }));

  // System Health & Diagnostics (`/api/health`)
  api.get("/health", async (_req, res) => {
    const db = await checkDbHealth();
    return res.json({
      status: "ok",
      nodeVersion: process.version,
      environment: process.env.NODE_ENV || "development",
      db,
      smtpConfigured: isSmtpConfigured(),
      cache: getCacheStats(),
    });
  });

  // Public & Auth API Routes
  api.use("/auth", authRoutes);
  api.use("/cars", publicCarsRouter);
  api.use("/blogs", publicBlogsRouter);
  api.use("/reviews", publicReviewsRouter);
  api.use("/leads", publicLeadsRouter);
  api.use("/faqs", publicFaqsRouter);
  api.use("/site-config", publicSiteConfigRouter);

  // Admin Dashboard Summary & Manual Cache Controls
  api.get("/admin/overview", requireAdminAuth, async (_req, res) => {
    if (!isDbConfigured()) {
      const [cars, blogs, reviews] = await Promise.all([
        getPublicCars(),
        getPublishedBlogs(),
        getApprovedReviews(),
      ]);
      return res.json({
        dbConfigured: false,
        availableCars: cars.length,
        reservedCars: 0,
        soldCars: 0,
        publishedBlogs: blogs.length,
        draftBlogs: 0,
        pendingReviews: 0,
        approvedReviews: reviews.length,
        newLeads: 0,
        totalLeads: 0,
        recentLeads: [],
        cacheStats: getCacheStats(),
      });
    }

    const overview = await getDashboardOverview();
    return res.json({
      dbConfigured: true,
      ...overview,
    });
  });

  api.get("/admin/cache/stats", requireAdminAuth, (_req, res) => {
    return res.json({ cache: getCacheStats() });
  });

  api.post("/admin/cache/clear", requireAdminAuth, (_req, res) => {
    const result = clearAllCache();
    return res.json({
      ok: true,
      message: "Live in-memory cache cleared immediately.",
      ...result,
    });
  });

  // Admin Resource CRUD & Upload Routes
  api.use("/admin/upload", uploadRoutes);
  api.use("/admin/cars", adminCarsRouter);
  api.use("/admin/blogs", adminBlogsRouter);
  api.use("/admin/reviews", adminReviewsRouter);
  api.use("/admin/leads", adminLeadsRouter);
  api.use("/admin/faqs", adminFaqsRouter);
  api.use("/admin/valuation-makes", adminValuationMakesRouter);
  api.use("/admin/settings", adminSettingsRouter);

  // Unmatched `/api/*` JSON 404
  api.use((req, res) => {
    return res.status(404).json({
      error: `API endpoint not found: ${req.method} ${req.originalUrl}`,
    });
  });

  // Centralized `/api/*` JSON Error Handler (Express requires 4-arg signature)
  api.use((err, _req, res, next) => {
    void next;
    const isUnconfiguredDb =
      typeof err?.message === "string" &&
      err.message.includes("MySQL database is not configured yet");

    if (isUnconfiguredDb) {
      return res.status(503).json({
        error: err.message,
        code: "DB_NOT_CONFIGURED",
      });
    }

    console.error("[WTCB Express API Error]:", err);
    return res.status(err.status || 500).json({
      error:
        process.env.NODE_ENV === "production"
          ? "An unexpected server error occurred."
          : err.message || "Internal server error",
    });
  });

  app.use("/api", api);

  return app;
}
