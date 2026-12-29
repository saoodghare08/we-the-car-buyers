import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import dotenv from "dotenv";
import mysql from "mysql2/promise";
import bcrypt from "bcryptjs";
import { MOTORS_INVENTORY, CAR_MAKES_MODELS } from "../src/data/carsData.js";
import {
  BLOG_POSTS,
  INITIAL_CUSTOMER_REVIEWS,
} from "../src/data/sitePagesData.js";
import { buildSeedFaqsList } from "../src/lib/repositories/faqsRepo.js";
import {
  buildDefaultBusinessContact,
  buildDefaultValuationSettings,
} from "../src/lib/repositories/settingsRepo.js";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const ROOT_DIR = path.resolve(__dirname, "..");

// Load `.env.local` first (local override), then fallback to `.env`
dotenv.config({ path: path.join(ROOT_DIR, ".env.local"), quiet: true });
dotenv.config({ path: path.join(ROOT_DIR, ".env"), quiet: true });

const KNOWN_MAKES = Object.keys(CAR_MAKES_MODELS).sort(
  (a, b) => b.length - a.length
);

function getSafeTablePrefix() {
  const raw = process.env.DB_TABLE_PREFIX || "wtcb_";
  if (!/^[a-zA-Z0-9_]+$/.test(raw)) {
    throw new Error(
      `Invalid DB_TABLE_PREFIX "${raw}". Only letters, numbers, and underscores are allowed.`
    );
  }
  return raw;
}

function parseMileageKm(mileageStr) {
  const digits = String(mileageStr || "").replace(/[^0-9]/g, "");
  return digits ? Number.parseInt(digits, 10) : 0;
}

function inferMakeAndModel(title) {
  const clean = String(title || "").trim();
  for (const make of KNOWN_MAKES) {
    if (clean.toLowerCase().startsWith(make.toLowerCase())) {
      const remainder = clean.slice(make.length).trim();
      return {
        make,
        model: remainder || clean,
      };
    }
  }
  const [firstWord, ...rest] = clean.split(/\s+/);
  return {
    make: firstWord || "Other",
    model: rest.join(" ") || clean,
  };
}

function parsePublishedDate(dateStr) {
  const parsed = new Date(dateStr);
  if (Number.isNaN(parsed.getTime())) {
    return new Date().toISOString().slice(0, 19).replace("T", " ");
  }
  return parsed.toISOString().slice(0, 19).replace("T", " ");
}

async function runSeed() {
  const isDryRun = process.argv.includes("--dry-run");
  const prefix = getSafeTablePrefix();

  const schemaPath = path.join(ROOT_DIR, "database", "schema.sql");
  const rawSchemaSql = fs.readFileSync(schemaPath, "utf8");
  const schemaSql =
    prefix === "wtcb_"
      ? rawSchemaSql
      : rawSchemaSql.replaceAll("wtcb_", prefix);

  const adminName = process.env.ADMIN_SEED_NAME || "We The Car Buyers Admin";
  const adminEmail = (
    process.env.ADMIN_SEED_EMAIL || "admin@wethecarbuyers.com"
  )
    .trim()
    .toLowerCase();
  const adminPassword =
    process.env.ADMIN_SEED_PASSWORD || "ChangeMeImmediately#2026";
  const passwordHash = await bcrypt.hash(adminPassword, 12);

  const preparedCars = MOTORS_INVENTORY.map((car, index) => {
    const { make, model } = inferMakeAndModel(car.title);
    return {
      legacy_key: car.id,
      slug: car.slug,
      title: car.title,
      subtitle: car.subtitle || "",
      make,
      model,
      year: Number(car.year) || 2024,
      category: ["suv", "sedan", "coupe", "pickup", "other"].includes(
        car.category
      )
        ? car.category
        : "suv",
      status: "available",
      featured_on_home: car.featuredOnHome ? 1 : 0,
      price_aed: Number(car.priceAed) || 0,
      monthly_emi: car.monthlyEmi || "",
      mileage_km: parseMileageKm(car.mileage),
      spec: car.spec || "GCC Specs",
      trim: car.trim || "",
      transmission: car.transmission || "Automatic",
      exterior_color: car.exteriorColor || "",
      interior_color: car.interiorColor || "",
      location: car.location || "Al Quoz 3, Dubai",
      badge: car.badge || "",
      cover_image: car.image,
      gallery_json: JSON.stringify(
        Array.isArray(car.gallery) && car.gallery.length > 0
          ? car.gallery
          : [car.image]
      ),
      about_json: JSON.stringify(car.about || []),
      premium_features_json: JSON.stringify(car.premiumFeatures || []),
      detailed_specs_json: JSON.stringify(car.detailedSpecs || []),
      sort_order: index + 1,
    };
  });

  const preparedBlogs = BLOG_POSTS.map((post) => ({
    slug: post.slug,
    title: post.title,
    category: post.category || "UAE Market Insights",
    read_time: post.readTime || "4 min read",
    cover_image: post.image || "/images/hero-banner.jpg",
    excerpt: post.excerpt || "",
    sections_json: JSON.stringify(post.sections || []),
    meta_title: `${post.title} | We The Car Buyers`,
    meta_description: post.excerpt || "",
    status: "published",
    display_date: post.date || "",
    published_at: parsePublishedDate(post.date),
  }));

  const preparedReviews = INITIAL_CUSTOMER_REVIEWS.map((rev) => ({
    legacy_key: rev.id,
    name: rev.name,
    rating: Math.min(5, Math.max(1, Number(rev.rating) || 5)),
    title: rev.title || "",
    vehicle: rev.vehicle || "",
    review_text: rev.review || "",
    verified: rev.verified ? 1 : 0,
    status: "approved",
    display_date: rev.date || "",
  }));

  if (isDryRun) {
    const seedFaqsPreview = buildSeedFaqsList();
    console.log("=== WTCB SEED DRY RUN VALIDATION ===");
    console.log(`Table prefix         : ${prefix}`);
    console.log(
      `Tables to ensure     : ${prefix}admins, ${prefix}cars, ${prefix}blog_posts, ${prefix}reviews, ${prefix}leads, ${prefix}faqs, ${prefix}valuation_makes, ${prefix}site_settings`
    );
    console.log(`Admin seed email     : ${adminEmail}`);
    console.log(`Bcrypt hash verified : ${passwordHash.startsWith("$2")}`);
    console.log(`Showroom cars ready  : ${preparedCars.length}`);
    console.log(`Blog posts ready     : ${preparedBlogs.length}`);
    console.log(`Customer reviews     : ${preparedReviews.length}`);
    console.log(`FAQs ready           : ${seedFaqsPreview.length}`);
    console.log(`Valuation makes      : ${Object.keys(CAR_MAKES_MODELS).length}`);
    console.log("=== DRY RUN PASSED ===");
    return;
  }

  const requiredEnv = ["DB_HOST", "DB_NAME", "DB_USER"];
  const missing = requiredEnv.filter((key) => !process.env[key]);
  if (missing.length > 0) {
    console.error(
      `Missing required database environment variables: ${missing.join(", ")}\n` +
        "Copy `.env.example` to `.env.local` (or set cPanel Environment variables) before running `npm run db:seed`."
    );
    process.exit(1);
  }

  const dbName = process.env.DB_NAME.trim();
  if (!/^[a-zA-Z0-9_]+$/.test(dbName)) {
    throw new Error(
      `Invalid DB_NAME "${dbName}". Only letters, numbers, and underscores are allowed.`
    );
  }

  const baseConnConfig = {
    host: process.env.DB_HOST.trim(),
    port: Number(process.env.DB_PORT) || 3306,
    user: process.env.DB_USER.trim(),
    password: process.env.DB_PASSWORD || "",
    charset: "utf8mb4",
    multipleStatements: true,
  };

  let connection;
  try {
    connection = await mysql.createConnection({
      ...baseConnConfig,
      database: dbName,
    });
  } catch (err) {
    if (err.code === "ER_BAD_DB_ERROR") {
      console.log(
        `Database "${dbName}" does not exist yet — creating it automatically...`
      );
      const bootstrapConn = await mysql.createConnection(baseConnConfig);
      await bootstrapConn.query(
        `CREATE DATABASE IF NOT EXISTS \`${dbName}\` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci`
      );
      await bootstrapConn.end();
      connection = await mysql.createConnection({
        ...baseConnConfig,
        database: dbName,
      });
    } else {
      throw err;
    }
  }

  try {
    console.log(`Applying schema with table prefix "${prefix}"...`);
    await connection.query(schemaSql);

    // Ensure `images_json` exists on pre-existing `reviews` tables
    const [reviewImgCols] = await connection.query(
      `SHOW COLUMNS FROM \`${prefix}reviews\` LIKE 'images_json'`
    );
    if (!Array.isArray(reviewImgCols) || reviewImgCols.length === 0) {
      await connection.query(
        `ALTER TABLE \`${prefix}reviews\` ADD COLUMN \`images_json\` TEXT NULL DEFAULT NULL AFTER \`review_text\``
      );
      console.log(`Added images_json column to ${prefix}reviews`);
    }

    // 1. Seed / Update Initial Admin Account
    await connection.execute(
      `INSERT INTO \`${prefix}admins\` (\`name\`, \`email\`, \`password_hash\`, \`role\`)
       VALUES (?, ?, ?, 'owner')
       ON DUPLICATE KEY UPDATE
         \`name\` = VALUES(\`name\`),
         \`password_hash\` = VALUES(\`password_hash\`)`,
      [adminName, adminEmail, passwordHash]
    );
    console.log(`Seeded admin account: ${adminEmail}`);

    // 2. Seed / Update Showroom Vehicles
    for (const car of preparedCars) {
      await connection.execute(
        `INSERT INTO \`${prefix}cars\` (
          \`legacy_key\`, \`slug\`, \`title\`, \`subtitle\`, \`make\`, \`model\`, \`year\`,
          \`category\`, \`status\`, \`featured_on_home\`, \`price_aed\`, \`monthly_emi\`,
          \`mileage_km\`, \`spec\`, \`trim\`, \`transmission\`, \`exterior_color\`,
          \`interior_color\`, \`location\`, \`badge\`, \`cover_image\`, \`gallery_json\`,
          \`about_json\`, \`premium_features_json\`, \`detailed_specs_json\`, \`sort_order\`
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ON DUPLICATE KEY UPDATE
          \`title\` = VALUES(\`title\`),
          \`subtitle\` = VALUES(\`subtitle\`),
          \`make\` = VALUES(\`make\`),
          \`model\` = VALUES(\`model\`),
          \`year\` = VALUES(\`year\`),
          \`category\` = VALUES(\`category\`),
          \`featured_on_home\` = VALUES(\`featured_on_home\`),
          \`price_aed\` = VALUES(\`price_aed\`),
          \`monthly_emi\` = VALUES(\`monthly_emi\`),
          \`mileage_km\` = VALUES(\`mileage_km\`),
          \`spec\` = VALUES(\`spec\`),
          \`trim\` = VALUES(\`trim\`),
          \`transmission\` = VALUES(\`transmission\`),
          \`exterior_color\` = VALUES(\`exterior_color\`),
          \`interior_color\` = VALUES(\`interior_color\`),
          \`location\` = VALUES(\`location\`),
          \`badge\` = VALUES(\`badge\`),
          \`cover_image\` = VALUES(\`cover_image\`),
          \`gallery_json\` = VALUES(\`gallery_json\`),
          \`about_json\` = VALUES(\`about_json\`),
          \`premium_features_json\` = VALUES(\`premium_features_json\`),
          \`detailed_specs_json\` = VALUES(\`detailed_specs_json\`),
          \`sort_order\` = VALUES(\`sort_order\`)`,
        [
          car.legacy_key,
          car.slug,
          car.title,
          car.subtitle,
          car.make,
          car.model,
          car.year,
          car.category,
          car.status,
          car.featured_on_home,
          car.price_aed,
          car.monthly_emi,
          car.mileage_km,
          car.spec,
          car.trim,
          car.transmission,
          car.exterior_color,
          car.interior_color,
          car.location,
          car.badge,
          car.cover_image,
          car.gallery_json,
          car.about_json,
          car.premium_features_json,
          car.detailed_specs_json,
          car.sort_order,
        ]
      );
    }
    console.log(`Seeded ${preparedCars.length} vehicles into ${prefix}cars`);

    // 3. Seed / Update Blog Articles
    for (const post of preparedBlogs) {
      await connection.execute(
        `INSERT INTO \`${prefix}blog_posts\` (
          \`slug\`, \`title\`, \`category\`, \`read_time\`, \`cover_image\`,
          \`excerpt\`, \`sections_json\`, \`meta_title\`, \`meta_description\`,
          \`status\`, \`display_date\`, \`published_at\`
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ON DUPLICATE KEY UPDATE
          \`title\` = VALUES(\`title\`),
          \`category\` = VALUES(\`category\`),
          \`read_time\` = VALUES(\`read_time\`),
          \`cover_image\` = VALUES(\`cover_image\`),
          \`excerpt\` = VALUES(\`excerpt\`),
          \`sections_json\` = VALUES(\`sections_json\`),
          \`meta_title\` = VALUES(\`meta_title\`),
          \`meta_description\` = VALUES(\`meta_description\`),
          \`display_date\` = VALUES(\`display_date\`),
          \`published_at\` = VALUES(\`published_at\`)`,
        [
          post.slug,
          post.title,
          post.category,
          post.read_time,
          post.cover_image,
          post.excerpt,
          post.sections_json,
          post.meta_title,
          post.meta_description,
          post.status,
          post.display_date,
          post.published_at,
        ]
      );
    }
    console.log(
      `Seeded ${preparedBlogs.length} articles into ${prefix}blog_posts`
    );

    // 4. Seed / Update Verified Customer Reviews
    for (const rev of preparedReviews) {
      await connection.execute(
        `INSERT INTO \`${prefix}reviews\` (
          \`legacy_key\`, \`name\`, \`rating\`, \`title\`, \`vehicle\`,
          \`review_text\`, \`verified\`, \`status\`, \`display_date\`
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
        ON DUPLICATE KEY UPDATE
          \`name\` = VALUES(\`name\`),
          \`rating\` = VALUES(\`rating\`),
          \`title\` = VALUES(\`title\`),
          \`vehicle\` = VALUES(\`vehicle\`),
          \`review_text\` = VALUES(\`review_text\`),
          \`verified\` = VALUES(\`verified\`),
          \`display_date\` = VALUES(\`display_date\`)`,
        [
          rev.legacy_key,
          rev.name,
          rev.rating,
          rev.title,
          rev.vehicle,
          rev.review_text,
          rev.verified,
          rev.status,
          rev.display_date,
        ]
      );
    }
    console.log(
      `Seeded ${preparedReviews.length} customer reviews into ${prefix}reviews`
    );

    // 5. Seed / Update Frequently Asked Questions (`wtcb_faqs`)
    await connection.execute(
      `DELETE FROM \`${prefix}faqs\`
       WHERE \`legacy_key\` = 'wp-faq-non-runner'
          OR LOWER(\`question\`) LIKE '%non-runner%'
          OR LOWER(\`question\`) LIKE '%non-running%'`
    );
    const preparedFaqs = buildSeedFaqsList();
    for (const faq of preparedFaqs) {
      await connection.execute(
        `INSERT INTO \`${prefix}faqs\` (
          \`legacy_key\`, \`category\`, \`question\`, \`answer\`,
          \`show_on_home\`, \`show_on_sell_page\`, \`is_active\`, \`sort_order\`
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
        ON DUPLICATE KEY UPDATE
          \`category\` = VALUES(\`category\`),
          \`question\` = VALUES(\`question\`),
          \`answer\` = VALUES(\`answer\`),
          \`show_on_home\` = VALUES(\`show_on_home\`),
          \`show_on_sell_page\` = VALUES(\`show_on_sell_page\`),
          \`sort_order\` = VALUES(\`sort_order\`)`,
        [
          faq.legacyKey,
          faq.category,
          faq.question,
          faq.answer,
          faq.showOnHome ? 1 : 0,
          faq.showOnSellPage ? 1 : 0,
          faq.isActive ? 1 : 0,
          faq.sortOrder,
        ]
      );
    }
    console.log(`Seeded ${preparedFaqs.length} FAQs into ${prefix}faqs`);

    // 6. Seed Valuation Makes & Models (`wtcb_valuation_makes` — INSERT IGNORE preserves custom admin edits)
    const makeEntries = Object.entries(CAR_MAKES_MODELS);
    for (let idx = 0; idx < makeEntries.length; idx += 1) {
      const [makeName, models] = makeEntries[idx];
      await connection.execute(
        `INSERT IGNORE INTO \`${prefix}valuation_makes\` (
          \`make_name\`, \`models_json\`, \`is_active\`, \`sort_order\`
        ) VALUES (?, ?, 1, ?)`,
        [makeName, JSON.stringify(models), idx + 1]
      );
    }
    console.log(
      `Ensured ${makeEntries.length} car makes & model lists in ${prefix}valuation_makes`
    );

    // 7. Seed Global Business Contact & Valuation Config (`wtcb_site_settings` — INSERT IGNORE preserves custom admin edits)
    const defaultContact = buildDefaultBusinessContact();
    const defaultValuationCfg = buildDefaultValuationSettings();

    await connection.execute(
      `INSERT IGNORE INTO \`${prefix}site_settings\` (\`setting_key\`, \`setting_value_json\`)
       VALUES ('business_contact', ?), ('valuation_config', ?)`,
      [JSON.stringify(defaultContact), JSON.stringify(defaultValuationCfg)]
    );
    console.log(
      `Ensured business_contact & valuation_config in ${prefix}site_settings`
    );

    console.log("Database seed completed successfully!");
  } finally {
    await connection.end();
  }
}

runSeed().catch((err) => {
  console.error("Database seed failed:", err);
  process.exit(1);
});