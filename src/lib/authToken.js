import jwt from "jsonwebtoken";

export const ADMIN_COOKIE_NAME = "wtcb_admin_token";
const DEV_FALLBACK_SECRET =
  "wtcb-local-dev-only-secret-change-in-production-2026";

export function getJwtSecret() {
  const configured = (process.env.JWT_SECRET || "").trim();
  if (
    configured &&
    configured !== "replace_with_64_character_random_secret_key"
  ) {
    return configured;
  }

  if (process.env.NODE_ENV === "production") {
    throw new Error(
      "JWT_SECRET environment variable must be set in production (cPanel -> Setup Node.js App -> Environment variables)."
    );
  }

  return DEV_FALLBACK_SECRET;
}

export function signAdminToken(admin) {
  const expiresIn = process.env.JWT_EXPIRES_IN || "7d";
  return jwt.sign(
    {
      sub: String(admin.id),
      email: admin.email,
      name: admin.name,
      role: admin.role || "owner",
    },
    getJwtSecret(),
    { expiresIn }
  );
}

export function verifyAdminToken(token) {
  if (!token || typeof token !== "string") return null;
  try {
    return jwt.verify(token, getJwtSecret());
  } catch {
    return null;
  }
}

