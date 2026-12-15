import {
  ADMIN_COOKIE_NAME,
  verifyAdminToken,
} from "../../src/lib/authToken.js";

export function extractRequestToken(req) {
  const cookieToken = req.cookies?.[ADMIN_COOKIE_NAME];
  if (cookieToken) return cookieToken;

  const authHeader = req.headers?.authorization || "";
  if (authHeader.startsWith("Bearer ")) {
    return authHeader.slice(7).trim();
  }

  return null;
}

export function requireAdminAuth(req, res, next) {
  const token = extractRequestToken(req);
  const payload = verifyAdminToken(token);

  if (!payload || !payload.sub) {
    return res.status(401).json({
      error: "Authentication required. Please sign in to the Dealership Portal.",
    });
  }

  req.admin = {
    id: Number(payload.sub),
    email: payload.email,
    name: payload.name,
    role: payload.role || "owner",
  };

  return next();
}

/**
 * Lightweight in-memory sliding-window IP rate limiter.
 * Protects `/api/auth/login` against brute-force and public forms against bot floods.
 */
export function createRateLimiter({
  windowMs = 15 * 60 * 1000,
  max = 15,
  message = "Too many requests from this IP. Please try again shortly.",
} = {}) {
  const buckets = new Map();

  return function rateLimitMiddleware(req, res, next) {
    const now = Date.now();
    const ip =
      req.ip ||
      req.headers["x-forwarded-for"]?.toString().split(",")[0]?.trim() ||
      "unknown";

    // Periodic cleanup when map grows
    if (buckets.size > 1000) {
      for (const [k, entry] of buckets.entries()) {
        if (entry.resetAt <= now) buckets.delete(k);
      }
    }

    const existing = buckets.get(ip);
    if (!existing || existing.resetAt <= now) {
      buckets.set(ip, { count: 1, resetAt: now + windowMs });
      return next();
    }

    existing.count += 1;
    if (existing.count > max) {
      const retryAfterSec = Math.ceil((existing.resetAt - now) / 1000);
      res.setHeader("Retry-After", String(retryAfterSec));
      return res.status(429).json({ error: message });
    }

    return next();
  };
}

