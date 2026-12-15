import path from "node:path";
import dotenv from "dotenv";
import mysql from "mysql2/promise";

if (!globalThis.__wtcbEnvLoaded) {
  const rootDir = process.cwd();
  dotenv.config({ path: path.join(rootDir, ".env.local"), quiet: true });
  dotenv.config({ path: path.join(rootDir, ".env"), quiet: true });
  globalThis.__wtcbEnvLoaded = true;
}

export function getTablePrefix() {
  const raw = process.env.DB_TABLE_PREFIX || "wtcb_";
  if (!/^[a-zA-Z0-9_]+$/.test(raw)) {
    throw new Error(
      `Unsafe DB_TABLE_PREFIX "${raw}". Use only alphanumeric characters and underscores.`
    );
  }
  return raw;
}

export function tableName(base) {
  return `\`${getTablePrefix()}${base}\``;
}

export function isDbConfigured() {
  const host = (process.env.DB_HOST || "").trim();
  const dbName = (process.env.DB_NAME || "").trim();
  const user = (process.env.DB_USER || "").trim();
  if (!host || !dbName || !user) return false;
  if (
    dbName === "cpaneluser_wtcb" &&
    process.env.DB_PASSWORD === "replace_with_strong_database_password"
  ) {
    return false;
  }
  return true;
}

export function getPool() {
  if (!isDbConfigured()) {
    throw new Error(
      "MySQL database is not configured yet. Set DB_HOST, DB_NAME, DB_USER, and DB_PASSWORD in .env.local or cPanel Environment variables."
    );
  }

  if (!globalThis.__wtcbMysqlPool) {
    const connectionLimit = Math.min(
      10,
      Math.max(1, Number(process.env.DB_CONNECTION_LIMIT) || 5)
    );

    globalThis.__wtcbMysqlPool = mysql.createPool({
      host: process.env.DB_HOST.trim(),
      port: Number(process.env.DB_PORT) || 3306,
      user: process.env.DB_USER.trim(),
      password: process.env.DB_PASSWORD || "",
      database: process.env.DB_NAME.trim(),
      charset: "utf8mb4",
      connectionLimit,
      waitForConnections: true,
      queueLimit: 0,
      enableKeepAlive: true,
      keepAliveInitialDelay: 10_000,
    });
  }

  return globalThis.__wtcbMysqlPool;
}

/**
 * Executes a read query against MySQL when configured, or falls back to static seed data
 * during local builds / unconfigured local development so the UI never crashes.
 */
export async function withDbFallback(queryFn, fallbackFn) {
  if (!isDbConfigured()) {
    return fallbackFn();
  }

  try {
    const pool = getPool();
    return await queryFn(pool);
  } catch (err) {
    if (process.env.NODE_ENV !== "production") {
      if (!globalThis.__wtcbDbFallbackWarned) {
        console.warn(
          `[WTCB DB] MySQL connection unavailable (${err.code || err.message}). Falling back to local seed data in development.`
        );
        globalThis.__wtcbDbFallbackWarned = true;
      }
      return fallbackFn();
    }
    throw err;
  }
}

export async function checkDbHealth() {
  const prefix = getTablePrefix();
  if (!isDbConfigured()) {
    return {
      configured: false,
      connected: false,
      prefix,
      latencyMs: null,
      mode: "static-seed-fallback",
    };
  }

  const startedAt = Date.now();
  try {
    const pool = getPool();
    await pool.query("SELECT 1 AS ok");
    return {
      configured: true,
      connected: true,
      prefix,
      latencyMs: Date.now() - startedAt,
      mode: "mysql-live",
    };
  } catch (err) {
    return {
      configured: true,
      connected: false,
      prefix,
      latencyMs: Date.now() - startedAt,
      mode: "mysql-error",
      error: err.code || err.message,
    };
  }
}

