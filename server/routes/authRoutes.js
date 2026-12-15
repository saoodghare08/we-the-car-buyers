import { Router } from "express";
import bcrypt from "bcryptjs";
import {
  ADMIN_COOKIE_NAME,
  signAdminToken,
} from "../../src/lib/authToken.js";
import { isDbConfigured } from "../../src/lib/db.js";
import {
  findAdminByEmail,
  findAdminById,
  touchAdminLastLogin,
  updateAdminPassword,
} from "../../src/lib/repositories/adminsRepo.js";
import {
  requireAdminAuth,
  createRateLimiter,
} from "../middleware/auth.js";

const router = Router();

const loginLimiter = createRateLimiter({
  windowMs: 15 * 60 * 1000,
  max: 10,
  message:
    "Too many sign-in attempts from this IP. Please wait 15 minutes before trying again.",
});

function getCookieOptions(req) {
  const isHttps =
    req.secure || req.headers["x-forwarded-proto"] === "https";
  return {
    httpOnly: true,
    sameSite: "lax",
    secure: process.env.NODE_ENV === "production" && Boolean(isHttps),
    path: "/",
    maxAge: 7 * 24 * 60 * 60 * 1000, // 7 days
  };
}

router.post("/login", loginLimiter, async (req, res) => {
  if (!isDbConfigured()) {
    return res.status(503).json({
      error:
        "MySQL database is not configured yet. Configure .env.local (or cPanel Environment variables) and run `npm run db:seed`.",
    });
  }

  const email = String(req.body?.email || "").trim().toLowerCase();
  const password = String(req.body?.password || "");

  if (!email || !password) {
    return res.status(400).json({
      error: "Please enter both your email address and password.",
    });
  }

  const admin = await findAdminByEmail(email);
  if (!admin) {
    return res.status(401).json({
      error: "Invalid email address or password.",
    });
  }

  const matches = await bcrypt.compare(password, admin.passwordHash);
  if (!matches) {
    return res.status(401).json({
      error: "Invalid email address or password.",
    });
  }

  await touchAdminLastLogin(admin.id);

  const token = signAdminToken(admin);
  res.cookie(ADMIN_COOKIE_NAME, token, getCookieOptions(req));

  return res.json({
    admin: {
      id: admin.id,
      name: admin.name,
      email: admin.email,
      role: admin.role,
    },
  });
});

router.post("/logout", (req, res) => {
  const opts = getCookieOptions(req);
  res.clearCookie(ADMIN_COOKIE_NAME, {
    httpOnly: true,
    sameSite: opts.sameSite,
    secure: opts.secure,
    path: "/",
  });
  return res.json({ ok: true });
});

router.get("/me", requireAdminAuth, async (req, res) => {
  if (!isDbConfigured()) {
    return res.json({ admin: req.admin });
  }
  const freshAdmin = await findAdminById(req.admin.id);
  if (!freshAdmin) {
    return res.status(401).json({ error: "Admin account no longer exists." });
  }
  return res.json({ admin: freshAdmin });
});

router.put("/password", requireAdminAuth, async (req, res) => {
  const currentPassword = String(req.body?.currentPassword || "");
  const newPassword = String(req.body?.newPassword || "");

  if (!currentPassword || newPassword.length < 8) {
    return res.status(400).json({
      error:
        "Current password is required and new password must be at least 8 characters.",
    });
  }

  const admin = await findAdminByEmail(req.admin.email);
  if (!admin) {
    return res.status(404).json({ error: "Admin account not found." });
  }

  const valid = await bcrypt.compare(currentPassword, admin.passwordHash);
  if (!valid) {
    return res.status(401).json({ error: "Current password is incorrect." });
  }

  const nextHash = await bcrypt.hash(newPassword, 12);
  await updateAdminPassword(admin.id, nextHash);

  return res.json({ ok: true, message: "Password updated successfully." });
});

export default router;

