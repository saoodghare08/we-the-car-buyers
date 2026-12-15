import { getPool, tableName } from "../db.js";

function mapAdminRow(row) {
  if (!row) return null;
  return {
    id: row.id,
    name: row.name,
    email: row.email,
    passwordHash: row.password_hash,
    role: row.role,
    lastLoginAt: row.last_login_at,
    createdAt: row.created_at,
  };
}

export async function findAdminByEmail(email) {
  const cleanEmail = String(email || "").trim().toLowerCase();
  if (!cleanEmail) return null;

  const pool = getPool();
  const [rows] = await pool.execute(
    `SELECT * FROM ${tableName("admins")} WHERE \`email\` = ? LIMIT 1`,
    [cleanEmail]
  );
  return mapAdminRow(rows[0]);
}

export async function findAdminById(id) {
  const numericId = Number(id);
  if (!Number.isInteger(numericId) || numericId <= 0) return null;

  const pool = getPool();
  const [rows] = await pool.execute(
    `SELECT \`id\`, \`name\`, \`email\`, \`role\`, \`last_login_at\`, \`created_at\`
     FROM ${tableName("admins")}
     WHERE \`id\` = ? LIMIT 1`,
    [numericId]
  );
  if (!rows[0]) return null;
  return {
    id: rows[0].id,
    name: rows[0].name,
    email: rows[0].email,
    role: rows[0].role,
    lastLoginAt: rows[0].last_login_at,
    createdAt: rows[0].created_at,
  };
}

export async function touchAdminLastLogin(id) {
  const pool = getPool();
  await pool.execute(
    `UPDATE ${tableName("admins")} SET \`last_login_at\` = NOW() WHERE \`id\` = ?`,
    [Number(id)]
  );
}

export async function updateAdminPassword(id, newPasswordHash) {
  const pool = getPool();
  await pool.execute(
    `UPDATE ${tableName("admins")} SET \`password_hash\` = ? WHERE \`id\` = ?`,
    [newPasswordHash, Number(id)]
  );
}

