import fs from "node:fs";
import path from "node:path";
import readline from "node:readline";
import { fileURLToPath } from "node:url";
import {
  slugifyText,
  parseNumericInt,
  estimateMonthlyEmi,
  formatDisplayDate,
  estimateReadTime,
} from "../src/lib/slugify.js";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const ROOT_DIR = path.resolve(__dirname, "..");
const SQL_DUMP_PATH = path.join(ROOT_DIR, "wethjbdj_wp841.sql");
const OUT_DIR = path.join(ROOT_DIR, "database", "wp-imports");
const PREFIX = (process.env.DB_TABLE_PREFIX || "wtcb_").trim();

// ============================================================================
// MYSQL ESCAPE & TUPLE PARSER HELPERS
// ============================================================================

function sqlVal(val) {
  if (val === null || val === undefined) return "NULL";
  if (typeof val === "number") {
    return Number.isFinite(val) ? String(val) : "0";
  }
  if (typeof val === "boolean") {
    return val ? "1" : "0";
  }
  const str = String(val)
    .replace(/\\/g, "\\\\")
    .replace(/\0/g, "\\0")
    .replace(/\n/g, "\\n")
    .replace(/\r/g, "\\r")
    .replace(/'/g, "\\'");
  return `'${str}'`;
}

function parseTableColumns(createBlock) {
  const cols = [];
  for (const line of createBlock.split(/\r?\n/)) {
    const trimmed = line.trim();
    if (trimmed.startsWith("`")) {
      const m = trimmed.match(/^`([^`]+)`/);
      if (m) cols.push(m[1]);
    }
  }
  return cols;
}

function parseValuesTuples(sqlLine, startIdx) {
  const rows = [];
  let i = startIdx;
  const len = sqlLine.length;

  while (i < len) {
    while (i < len && sqlLine[i] !== "(") {
      if (sqlLine[i] === ";") return rows;
      i++;
    }
    if (i >= len) break;
    i++;

    const row = [];
    while (i < len) {
      while (i < len && " \t\r\n".includes(sqlLine[i])) i++;
      if (i >= len) break;
      if (sqlLine[i] === ")") {
        i++;
        rows.push(row);
        break;
      }
      if (sqlLine[i] === "'") {
        i++;
        let out = "";
        let chunkStart = i;
        while (i < len) {
          const ch = sqlLine[i];
          if (ch === "\\") {
            out += sqlLine.slice(chunkStart, i);
            i++;
            if (i < len) {
              const esc = sqlLine[i];
              if (esc === "n") out += "\n";
              else if (esc === "r") out += "\r";
              else if (esc === "t") out += "\t";
              else if (esc === "0") out += "\0";
              else out += esc;
              i++;
            }
            chunkStart = i;
          } else if (ch === "'") {
            if (i + 1 < len && sqlLine[i + 1] === "'") {
              out += sqlLine.slice(chunkStart, i) + "'";
              i += 2;
              chunkStart = i;
            } else {
              out += sqlLine.slice(chunkStart, i);
              i++;
              break;
            }
          } else {
            i++;
          }
        }
        row.push(out);
      } else {
        const tokStart = i;
        while (i < len && sqlLine[i] !== "," && sqlLine[i] !== ")") i++;
        const rawTok = sqlLine.slice(tokStart, i).trim();
        row.push(rawTok === "NULL" ? null : rawTok);
      }
      while (i < len && (sqlLine[i] === " " || sqlLine[i] === "\t")) i++;
      if (sqlLine[i] === ",") i++;
      else if (sqlLine[i] === ")") {
        i++;
        rows.push(row);
        break;
      }
    }
  }
  return rows;
}

function rowToObject(cols, tuple) {
  const obj = {};
  for (let k = 0; k < cols.length; k++) obj[cols[k]] = tuple[k];
  return obj;
}

// ============================================================================
// HTML & CONTENT NORMALIZATION HELPERS
// ============================================================================

function decodeHtmlEntities(input) {
  return String(input || "")
    .replace(/&#x([0-9a-fA-F]+);/g, (_, hex) => {
      try {
        return String.fromCodePoint(Number.parseInt(hex, 16));
      } catch {
        return "";
      }
    })
    .replace(/&#(\d+);/g, (_, dec) => {
      try {
        return String.fromCodePoint(Number.parseInt(dec, 10));
      } catch {
        return "";
      }
    })
    .replace(/&nbsp;/gi, " ")
    .replace(/&amp;/gi, "&")
    .replace(/&quot;/gi, '"')
    .replace(/&#039;|&apos;|&rsquo;|&lsquo;/gi, "'")
    .replace(/&ldquo;|&rdquo;/gi, '"')
    .replace(/&ndash;/gi, "–")
    .replace(/&mdash;/gi, "—")
    .replace(/&hellip;/gi, "…")
    .replace(/&lt;/gi, "<")
    .replace(/&gt;/gi, ">");
}

function cleanLandmarkCopy(text) {
  return String(text || "")
    .replace(
      /Al Quoz Landmark,\s*Gold\s*(?:&|And)\s*Diamond Park(?:\s*Business Centre)?,?\s*(?:Near RTA Tasjeel,?\s*)?/gi,
      "Warehouse 6, 3 St - Al Quoz Ind. Third, Al Quoz, "
    )
    .replace(/\s*\(?(?:right\s+)?(?:near|beside)\s+RTA\s+Tasjeel\)?/gi, "");
}

function stripTagsToParagraphs(htmlFragment) {
  let s = String(htmlFragment || "");
  // Convert list items to crisp bullets
  s = s.replace(/<li[^>]*>([\s\S]*?)<\/li>/gi, (_, inner) => {
    const cleanItem = decodeHtmlEntities(inner.replace(/<[^>]+>/g, " "))
      .replace(/[ \t]+/g, " ")
      .trim();
    return cleanItem ? `\n• ${cleanItem}\n` : "";
  });
  // Block boundaries -> double newlines
  s = s.replace(/<\/(p|div|ul|ol|blockquote|h3|h4|h5|table|tr)>/gi, "\n\n");
  s = s.replace(/<br\s*\/?>/gi, "\n");
  // Strip remaining HTML tags and WP shortcodes
  s = s.replace(/\[\/?[a-zA-Z0-9_-]+[^\]]*\]/g, "");
  s = s.replace(/<[^>]+>/g, "");
  s = decodeHtmlEntities(s);
  s = cleanLandmarkCopy(s);
  // Normalize whitespace & blank lines
  return s
    .split(/\r?\n/)
    .map((line) => line.replace(/[ \t]+/g, " ").trim())
    .join("\n")
    .replace(/\n{3,}/g, "\n\n")
    .trim();
}

function parseWpBlogSections(html) {
  const raw = String(html || "");
  // Split into sections at <h2>...</h2> headings
  const headingRegex = /<h2[^>]*>([\s\S]*?)<\/h2>/gi;
  const sections = [];
  let lastIdx = 0;
  let match;

  while ((match = headingRegex.exec(raw)) !== null) {
    if (match.index > lastIdx) {
      const introBody = stripTagsToParagraphs(raw.slice(lastIdx, match.index));
      if (introBody) {
        if (sections.length === 0) {
          sections.push({ heading: "", body: introBody });
        } else {
          sections[sections.length - 1].body = `${sections[sections.length - 1].body}\n\n${introBody}`.trim();
        }
      }
    }
    const headingText = cleanLandmarkCopy(
      decodeHtmlEntities(match[1].replace(/<[^>]+>/g, " "))
        .replace(/\s+/g, " ")
        .trim()
    );
    sections.push({ heading: headingText, body: "" });
    lastIdx = match.index + match[0].length;
  }

  const tailBody = stripTagsToParagraphs(raw.slice(lastIdx));
  if (tailBody) {
    if (sections.length === 0) {
      sections.push({ heading: "", body: tailBody });
    } else {
      sections[sections.length - 1].body = `${sections[sections.length - 1].body}\n\n${tailBody}`.trim();
    }
  }

  return sections.filter((sec) => sec.heading || sec.body);
}

function classifyBlogCategory(title, slug) {
  const hay = `${title} ${slug}`.toLowerCase();
  if (/loan|mortgage|finance|document|paperwork/.test(hay)) {
    return "Bank Finance & RTA";
  }
  if (/chinese|geely|jetour|mg|chery|haval|byd/.test(hay)) {
    return "Chinese Cars UAE";
  }
  if (/scam|mistake|safe|check-before|trust/.test(hay)) {
    return "Seller Protection";
  }
  if (/inspection|valuation|evaluation|worth|resale|market-price/.test(hay)) {
    return "Car Inspection & Valuation";
  }
  if (/instant|cash|20-min|fast|quick|same-day/.test(hay)) {
    return "Instant Car Selling";
  }
  return "UAE Market Insights";
}

function rewriteWpUploadUrl(rawUrl, fallback = "") {
  const s = String(rawUrl || "").trim();
  if (!s) return fallback;
  const m = s.match(/\/wp-content\/uploads\/(.+)$/i);
  if (m) {
    return `/uploads/wp/${m[1]}`;
  }
  if (s.startsWith("/uploads/") || s.startsWith("/images/")) return s;
  return fallback;
}

function cleanYoastText(raw, fallbackTitle = "") {
  let s = decodeHtmlEntities(String(raw || ""))
    .replace(/%%title%%/gi, fallbackTitle)
    .replace(/%%sep%%/gi, "|")
    .replace(/%%sitename%%/gi, "We The Car Buyers")
    .replace(/%%page%%/gi, "")
    .replace(/\s+/g, " ")
    .trim();
  s = cleanLandmarkCopy(s);
  return s;
}

function toTitleCaseCarName(str) {
  const raw = String(str || "").trim();
  if (!raw) return "";
  // Preserve uppercase acronyms like BMW, MG, BAW, TT, SUV, GLS, GXR, SE, GT, RS4, QX80
  const keepUpper = new Set([
    "BMW",
    "MG",
    "BAW",
    "GAC",
    "BYD",
    "GMC",
    "TT",
    "SUV",
    "GLS",
    "GXR",
    "SE",
    "LX",
    "EX",
    "GT",
    "RS",
    "RS4",
    "GT4",
    "QX80",
    "X50",
    "T2",
    "T01",
    "HS",
    "H2",
    "V6",
    "V8",
    "GCC",
    "AWD",
    "4WD",
  ]);
  return raw
    .split(/\s+/)
    .map((word) => {
      const upper = word.toUpperCase();
      if (keepUpper.has(upper) || /\d/.test(word)) return upper === word ? word : word;
      if (word === upper && word.length > 2) {
        return word.charAt(0).toUpperCase() + word.slice(1).toLowerCase();
      }
      return word;
    })
    .join(" ");
}

function inferCarCategory(title, specsObj) {
  const body = `${title} ${specsObj["body type"] || ""}`.toLowerCase();
  if (/raptor|f-150|pickup|hilux|sierra|ram/.test(body)) return "pickup";
  if (/tt|camaro|mustang|cayman|boxster|coupe|convertible/.test(body)) {
    return "coupe";
  }
  if (/civic|accord|panamera|5-series|535i|prius|micra|sedan|hatchback|avant|wagon/.test(body)) {
    return "sedan";
  }
  return "suv";
}

function deriveGoogleReviewHeadline(text, rating) {
  const clean = String(text || "").replace(/\s+/g, " ").trim();
  if (/two cars sold/i.test(clean)) {
    return "Two cars sold in under 20 minutes — cash on the spot";
  }
  if (/baic/i.test(clean)) {
    return "Smooth BAIC purchase & export support";
  }
  if (/transparent with the vehicle/i.test(clean)) {
    return "Transparent dealership & helpful buying process";
  }
  if (/less than 20 min/i.test(clean)) {
    return "Fast deal — car sold in less than 20 minutes";
  }
  if (/honda civic/i.test(clean)) {
    return "Bought a Honda Civic — very supportive team";
  }
  if (/mg hs/i.test(clean)) {
    return "Great experience buying my MG HS";
  }
  if (/happy to choose this showroom/i.test(clean)) {
    return "Very happy choosing We The Car Buyers";
  }
  if (/clean as advertised/i.test(clean)) {
    return "Clean car as advertised with zero hidden fees";
  }
  if (/less than 2 minutes/i.test(clean)) {
    return "Straightforward & honest deal maker";
  }
  if (Number(rating) >= 5) return "Excellent service at We The Car Buyers";
  return "Good experience at We The Car Buyers";
}

function deriveGoogleReviewVehicle(text) {
  const clean = String(text || "");
  if (/baic/i.test(clean)) return "BAIC Buyer — Google Review";
  if (/honda civic/i.test(clean)) return "Honda Civic — Google Review";
  if (/mg hs/i.test(clean)) return "MG HS — Google Review";
  if (/two cars sold|car sold|buying service for used car/i.test(clean)) {
    return "Verified Seller — Google Review";
  }
  return "Verified Customer — Google Review";
}

// ============================================================================
// MAIN EXTRACTION PIPELINE
// ============================================================================

async function main() {
  if (!fs.existsSync(SQL_DUMP_PATH)) {
    throw new Error(`WordPress SQL dump not found at ${SQL_DUMP_PATH}`);
  }
  fs.mkdirSync(OUT_DIR, { recursive: true });

  const tableSchemas = {};
  let currentCreateTable = null;
  let createBuffer = [];
  let activeInsertTable = null;
  let activeInsertCols = null;
  let insertBuffer = "";

  const TARGET_TABLES = new Set([
    "wp0y_posts",
    "wp0y_postmeta",
    "wp0y_trustindex_google_reviews",
    "wp0y_glsr_ratings",
    "wp0y_wpforms_entries",
  ]);

  const postsById = new Map();
  const attachmentsById = new Map();
  const postMetaById = new Map();
  const trustindexGoogleReviews = [];
  const glsrRatings = [];
  const wpformsEntries = [];

  const processInsert = (table, explicitCols, fullSql) => {
    const cols = explicitCols || tableSchemas[table] || [];
    const valMatch = fullSql.match(/\bVALUES\s*/i);
    if (!valMatch) return;
    const tuples = parseValuesTuples(
      fullSql,
      valMatch.index + valMatch[0].length
    );

    if (table === "wp0y_posts") {
      for (const t of tuples) {
        const r = rowToObject(cols, t);
        if (r.post_type === "attachment") {
          attachmentsById.set(String(r.ID), r.guid || "");
        } else if (
          ["post", "motors", "site-review", "wpforms", "page"].includes(
            r.post_type
          )
        ) {
          postsById.set(String(r.ID), r);
        }
      }
    } else if (table === "wp0y_postmeta") {
      for (const t of tuples) {
        const r = rowToObject(cols, t);
        const mk = r.meta_key || "";
        if (mk.startsWith("_elementor") || mk.startsWith("_oembed")) continue;
        const pid = String(r.post_id);
        if (!postMetaById.has(pid)) postMetaById.set(pid, {});
        postMetaById.get(pid)[mk] = r.meta_value;
      }
    } else if (table === "wp0y_trustindex_google_reviews") {
      for (const t of tuples) trustindexGoogleReviews.push(rowToObject(cols, t));
    } else if (table === "wp0y_glsr_ratings") {
      for (const t of tuples) glsrRatings.push(rowToObject(cols, t));
    } else if (table === "wp0y_wpforms_entries") {
      for (const t of tuples) wpformsEntries.push(rowToObject(cols, t));
    }
  };

  console.log("1/3 Streaming and parsing WordPress SQL dump...");
  const rl = readline.createInterface({
    input: fs.createReadStream(SQL_DUMP_PATH, { encoding: "utf8" }),
    crlfDelay: Infinity,
  });

  for await (const line of rl) {
    if (currentCreateTable) {
      createBuffer.push(line);
      if (/^\)\s*ENGINE=/i.test(line.trim())) {
        tableSchemas[currentCreateTable] = parseTableColumns(
          createBuffer.join("\n")
        );
        currentCreateTable = null;
        createBuffer = [];
      }
      continue;
    }

    const cm = line.match(/^CREATE TABLE\s+`([^`]+)`/i);
    if (cm) {
      currentCreateTable = cm[1];
      createBuffer = [line];
      continue;
    }

    if (activeInsertTable) {
      insertBuffer += "\n" + line;
      if (line.trimEnd().endsWith(";")) {
        processInsert(activeInsertTable, activeInsertCols, insertBuffer);
        activeInsertTable = null;
        activeInsertCols = null;
        insertBuffer = "";
      }
      continue;
    }

    const im = line.match(
      /^INSERT INTO\s+`([^`]+)`(?:\s*\(([^)]+)\))?\s+VALUES/i
    );
    if (im) {
      const tbl = im[1];
      if (!TARGET_TABLES.has(tbl)) continue;
      const explicitCols = im[2]
        ? im[2].split(",").map((c) => c.trim().replace(/^`|`$/g, ""))
        : null;
      if (line.trimEnd().endsWith(";")) {
        processInsert(tbl, explicitCols, line);
      } else {
        activeInsertTable = tbl;
        activeInsertCols = explicitCols;
        insertBuffer = line;
      }
    }
  }

  console.log("2/3 Transforming clean datasets and generating separate SQL files...");

  // ==========================================================================
  // FILE 1: `01_blogs.sql` (48 Published + 1 Draft Legitimate UAE Articles)
  // ==========================================================================
  const rawBlogs = [...postsById.values()]
    .filter(
      (p) =>
        p.post_type === "post" &&
        ["publish", "draft"].includes(p.post_status) &&
        Number(p.post_author) === 1 &&
        Number(p.ID) <= 6172
    )
    .sort((a, b) => Number(a.ID) - Number(b.ID));

  const blogLines = [
    "-- ============================================================================",
    "-- WE THE CAR BUYERS — WORDPRESS BLOG ARTICLES IMPORT (`01_blogs.sql`)",
    `-- Target table: \`${PREFIX}blog_posts\``,
    "-- Contains 48 published UAE automotive guides + 1 genuine draft (36 hacked spam posts excluded).",
    "-- Note: Copy your backed-up `wp-content/uploads/2025` & `2026` folders into",
    "--       `/home/wethjbdj/car_uploads/wp/` on cPanel so `/uploads/wp/...` images resolve.",
    "-- ============================================================================",
    "",
    "SET NAMES utf8mb4;",
    "SET time_zone = '+04:00';",
    "",
  ];

  let blogCount = 0;
  for (const post of rawBlogs) {
    const meta = postMetaById.get(String(post.ID)) || {};
    if (meta._wp_cg_1ced1124_pm) continue;

    const title = cleanLandmarkCopy(decodeHtmlEntities(post.post_title || "").trim());
    if (!title) continue;
    const slug = slugifyText(post.post_name || title);
    const sections = parseWpBlogSections(post.post_content || "");
    if (sections.length === 0) continue;

    const firstText = sections[0]?.body || "";
    const rawExcerpt = post.post_excerpt
      ? stripTagsToParagraphs(post.post_excerpt)
      : firstText.split("\n").find((l) => l.length > 40) || firstText;
    const excerpt = rawExcerpt.slice(0, 320).trim();

    const yoastMins = Number.parseInt(
      meta["_yoast_wpseo_estimated-reading-time-minutes"] || "",
      10
    );
    const readTime =
      Number.isFinite(yoastMins) && yoastMins > 0
        ? `${yoastMins} min read`
        : estimateReadTime(sections, excerpt);

    const thumbGuid = meta._thumbnail_id
      ? attachmentsById.get(String(meta._thumbnail_id))
      : "";
    const coverImage = rewriteWpUploadUrl(thumbGuid, "/images/hero-banner.jpg");

    const metaTitle = (
      cleanYoastText(meta._yoast_wpseo_title, title) ||
      `${title} | We The Car Buyers`
    ).slice(0, 240);
    const metaDescription = (
      cleanYoastText(meta._yoast_wpseo_metadesc, title) || excerpt
    ).slice(0, 320);

    const status = post.post_status === "publish" ? "published" : "draft";
    const pubDateStr =
      post.post_date && !post.post_date.startsWith("0000")
        ? post.post_date
        : "2025-08-01 10:00:00";
    const displayDate = formatDisplayDate(new Date(pubDateStr.replace(" ", "T")));

    blogLines.push(
      `INSERT INTO \`${PREFIX}blog_posts\` (`,
      `  \`slug\`, \`title\`, \`category\`, \`read_time\`, \`cover_image\`,`,
      `  \`excerpt\`, \`sections_json\`, \`meta_title\`, \`meta_description\`,`,
      `  \`status\`, \`display_date\`, \`published_at\`, \`created_at\``,
      `) VALUES (`,
      `  ${sqlVal(slug)}, ${sqlVal(title.slice(0, 240))}, ${sqlVal(classifyBlogCategory(title, slug))}, ${sqlVal(readTime)}, ${sqlVal(coverImage)},`,
      `  ${sqlVal(excerpt)}, ${sqlVal(JSON.stringify(sections))}, ${sqlVal(metaTitle)}, ${sqlVal(metaDescription)},`,
      `  ${sqlVal(status)}, ${sqlVal(displayDate)}, ${status === "published" ? sqlVal(pubDateStr) : "NULL"}, ${sqlVal(pubDateStr)}`,
      `) ON DUPLICATE KEY UPDATE`,
      `  \`title\` = VALUES(\`title\`),`,
      `  \`category\` = VALUES(\`category\`),`,
      `  \`read_time\` = VALUES(\`read_time\`),`,
      `  \`cover_image\` = IF(\`cover_image\` LIKE '/uploads/blogs/%', \`cover_image\`, VALUES(\`cover_image\`)),`,
      `  \`excerpt\` = VALUES(\`excerpt\`),`,
      `  \`sections_json\` = VALUES(\`sections_json\`),`,
      `  \`meta_title\` = VALUES(\`meta_title\`),`,
      `  \`meta_description\` = VALUES(\`meta_description\`),`,
      `  \`display_date\` = VALUES(\`display_date\`),`,
      `  \`published_at\` = COALESCE(\`published_at\`, VALUES(\`published_at\`));`,
      ""
    );
    blogCount++;
  }

  fs.writeFileSync(
    path.join(OUT_DIR, "01_blogs.sql"),
    blogLines.join("\n"),
    "utf8"
  );

  // ==========================================================================
  // FILE 2: `02_reviews.sql` (10 Verified Google Reviews + 12 Genuine Site Reviews)
  // ==========================================================================
  const reviewLines = [
    "-- ============================================================================",
    "-- WE THE CAR BUYERS — CUSTOMER & GOOGLE MAPS REVIEWS IMPORT (`02_reviews.sql`)",
    `-- Target table: \`${PREFIX}reviews\``,
    "-- Contains 22 verified reviews (10 recent Google Maps reviews + 12 genuine website reviews).",
    "-- All 38 bot-spam gibberish submissions from the old WordPress site have been stripped.",
    "-- ============================================================================",
    "",
    "SET NAMES utf8mb4;",
    "SET time_zone = '+04:00';",
    "",
  ];

  const preparedReviews = [];

  // Part A: 12 Genuine Website Customer Reviews (ordered oldest -> newest so Google Sept-Oct 2026 sit near top!)
  const GENUINE_GLSR_REVIEW_POST_IDS = new Set([
    "3850",
    "3851",
    "3852",
    "4596",
    "4609",
    "4612",
    "4652",
    "5115",
    "5117",
    "5488",
    "5508",
    "5641",
  ]);

  for (const r of glsrRatings) {
    const revPostId = String(r.review_id);
    if (!GENUINE_GLSR_REVIEW_POST_IDS.has(revPostId)) continue;
    const post = postsById.get(revPostId);
    if (!post) continue;

    const cleanBody = decodeHtmlEntities(post.post_content || "")
      .replace(/^[⭐\s]+/u, "")
      .replace(/\r\n/g, "\n")
      .replace(/\n{3,}/g, "\n\n")
      .trim();
    const cleanTitle = decodeHtmlEntities(post.post_title || "").trim();
    const dateStr = post.post_date || "2025-07-01 12:00:00";
    const displayDate = formatDisplayDate(new Date(dateStr.replace(" ", "T")));

    let vehicle = "Verified Customer — UAE";
    if (/hyundai sonata/i.test(`${cleanTitle} ${cleanBody}`)) {
      vehicle = "Hyundai Sonata — Verified Seller";
    } else if (/gac emkoo/i.test(`${cleanTitle} ${cleanBody}`)) {
      vehicle = "GAC Emkoo — Verified Buyer";
    } else if (/sold/i.test(cleanBody)) {
      vehicle = "Verified Car Seller — Dubai";
    }

    preparedReviews.push({
      legacyKey: `wp-site-${revPostId}`,
      name: decodeHtmlEntities(r.name || "UAE Customer").trim(),
      rating: Math.min(5, Math.max(1, Math.round(Number(r.rating) || 5))),
      title: cleanTitle.slice(0, 200),
      vehicle,
      reviewText: cleanBody,
      displayDate,
      createdAt: dateStr,
    });
  }

  // Part B: 10 Verified Google Maps Reviews (`wp0y_trustindex_google_reviews`, Place ID ChIJYe4fSslDXz4RNeeo0vtgTCc)
  const sortedGoogle = [...trustindexGoogleReviews].sort((a, b) =>
    String(a.date || "").localeCompare(String(b.date || ""))
  );
  for (const g of sortedGoogle) {
    if (String(g.hidden) === "1") continue;
    const rawText = decodeHtmlEntities(g.text || "")
      .replace(/\r\n/g, "\n")
      .trim();
    if (!rawText) continue;

    const rating = Math.min(
      5,
      Math.max(1, Math.round(Number.parseFloat(g.rating) || 5))
    );
    const dateIso = g.date ? `${g.date} 14:00:00` : "2026-09-20 14:00:00";
    const displayDate = formatDisplayDate(new Date(dateIso.replace(" ", "T")));

    preparedReviews.push({
      legacyKey: `wp-google-${g.id}`,
      name: decodeHtmlEntities(g.user || "Google Reviewer").trim(),
      rating,
      title: deriveGoogleReviewHeadline(rawText, rating),
      vehicle: deriveGoogleReviewVehicle(rawText),
      reviewText: rawText,
      displayDate,
      createdAt: dateIso,
    });
  }

  // Sort chronologically so newest reviews get the highest auto-increment IDs and appear first!
  preparedReviews.sort((a, b) =>
    String(a.createdAt).localeCompare(String(b.createdAt))
  );

  for (const rev of preparedReviews) {
    reviewLines.push(
      `INSERT INTO \`${PREFIX}reviews\` (`,
      `  \`legacy_key\`, \`name\`, \`rating\`, \`title\`, \`vehicle\`,`,
      `  \`review_text\`, \`verified\`, \`status\`, \`display_date\`, \`created_at\``,
      `) VALUES (`,
      `  ${sqlVal(rev.legacyKey)}, ${sqlVal(rev.name.slice(0, 140))}, ${rev.rating}, ${sqlVal(rev.title)}, ${sqlVal(rev.vehicle)},`,
      `  ${sqlVal(rev.reviewText)}, 1, 'approved', ${sqlVal(rev.displayDate)}, ${sqlVal(rev.createdAt)}`,
      `) ON DUPLICATE KEY UPDATE`,
      `  \`name\` = VALUES(\`name\`),`,
      `  \`rating\` = VALUES(\`rating\`),`,
      `  \`title\` = VALUES(\`title\`),`,
      `  \`vehicle\` = VALUES(\`vehicle\`),`,
      `  \`review_text\` = VALUES(\`review_text\`),`,
      `  \`verified\` = 1,`,
      `  \`display_date\` = VALUES(\`display_date\`);`,
      ""
    );
  }

  fs.writeFileSync(
    path.join(OUT_DIR, "02_reviews.sql"),
    reviewLines.join("\n"),
    "utf8"
  );

  // ==========================================================================
  // FILE 3: `03_cars.sql` (Showroom `motors` Inventory + ACF Specs & Galleries)
  // ==========================================================================
  const rawMotors = [...postsById.values()]
    .filter(
      (p) =>
        p.post_type === "motors" &&
        ["publish", "draft"].includes(p.post_status)
    )
    .sort((a, b) => Number(a.ID) - Number(b.ID));

  const carLines = [
    "-- ============================================================================",
    "-- WE THE CAR BUYERS — SHOWROOM VEHICLES IMPORT (`03_cars.sql`)",
    `-- Target table: \`${PREFIX}cars\``,
    "-- Imports WordPress `motors` listings with full ACF specs, features, descriptions & galleries.",
    "-- Vehicles with a listed AED price import as `available`; unpriced/draft vehicles import as",
    "-- `sold` (hidden on public `/motors` so no `AED 0` card ever appears until priced in `/admin/cars`).",
    "-- Note: Copy `wp-content/uploads/2026` into `/home/wethjbdj/car_uploads/wp/2026` on cPanel.",
    "-- ============================================================================",
    "",
    "SET NAMES utf8mb4;",
    "SET time_zone = '+04:00';",
    "",
  ];

  const usedCarSlugs = new Set();
  let carCount = 0;
  let availableCarCount = 0;
  let hiddenUnpricedCarCount = 0;

  for (const mPost of rawMotors) {
    const meta = postMetaById.get(String(mPost.ID)) || {};
    const rawTitle = decodeHtmlEntities(
      meta.car_name || mPost.post_title || ""
    ).trim();
    if (!rawTitle) continue;

    const cleanTitle = toTitleCaseCarName(rawTitle);
    const subtitle = cleanLandmarkCopy(
      decodeHtmlEntities(meta.car_subtitle || meta.subtitle || "").trim()
    );

    let desiredSlug = slugifyText(
      (mPost.post_name || cleanTitle).replace(/-copy-title$/i, "")
    );
    if (!desiredSlug) desiredSlug = `vehicle-${mPost.ID}`;
    if (usedCarSlugs.has(desiredSlug)) {
      desiredSlug = `${desiredSlug}-${mPost.ID}`;
    }
    usedCarSlugs.add(desiredSlug);

    // Extract top `specs` & `detailed_specifications`
    const specsMap = {};
    const detailedSpecs = [];
    const seenSpecLabels = new Set();

    const detailCount = Math.min(
      25,
      Number.parseInt(meta.detailed_specifications || "0", 10) || 20
    );
    for (let i = 0; i < detailCount; i++) {
      const lbl = decodeHtmlEntities(
        meta[`detailed_specifications_${i}_specification_label`] || ""
      )
        .replace(/\s+/g, " ")
        .trim();
      const val = cleanLandmarkCopy(
        decodeHtmlEntities(
          meta[`detailed_specifications_${i}_specification_value`] || ""
        )
          .replace(/—\s*(?:verify|confirm)/gi, "")
          .replace(/\s+/g, " ")
          .trim()
      );
      if (lbl && val && val.toLowerCase() !== "unknown" && val.toLowerCase() !== "year") {
        specsMap[lbl.toLowerCase()] = val;
        if (!seenSpecLabels.has(lbl.toLowerCase())) {
          seenSpecLabels.add(lbl.toLowerCase());
          detailedSpecs.push({ label: lbl, value: val });
        }
      }
    }

    const quickSpecsCount = Math.min(
      15,
      Number.parseInt(meta.specs || "0", 10) || 12
    );
    for (let i = 0; i < quickSpecsCount; i++) {
      const lbl = decodeHtmlEntities(meta[`specs_${i}_spec_label`] || "")
        .replace(/\s+/g, " ")
        .trim();
      const val = cleanLandmarkCopy(
        decodeHtmlEntities(meta[`specs_${i}_spec_value`] || "")
          .replace(/—\s*(?:verify|confirm)/gi, "")
          .replace(/\s+/g, " ")
          .trim()
      );
      if (lbl && val && val.toLowerCase() !== "unknown" && val.toLowerCase() !== "year") {
        if (!specsMap[lbl.toLowerCase()]) {
          specsMap[lbl.toLowerCase()] = val;
        }
        if (!seenSpecLabels.has(lbl.toLowerCase())) {
          seenSpecLabels.add(lbl.toLowerCase());
          detailedSpecs.push({ label: lbl, value: val });
        }
      }
    }

    // Parse Year
    const yearMatch =
      `${specsMap.year || ""} ${mPost.post_title || ""} ${subtitle}`.match(
        /\b(199\d|20[0-2]\d)\b/
      );
    const year = yearMatch ? Number.parseInt(yearMatch[1], 10) : 2020;

    // Parse Price AED (from `car_price` or `AED 147,500` inside `car_subtitle`)
    let priceAed = parseNumericInt(meta.car_price, 0);
    if (priceAed === 0) {
      const subPriceMatch = `${subtitle} ${meta.car_description || ""}`.match(
        /AED\s*[-:]?\s*([0-9][0-9,]{3,})/i
      );
      if (subPriceMatch) {
        priceAed = parseNumericInt(subPriceMatch[1], 0);
      }
    }
    const monthlyEmi = priceAed > 0 ? estimateMonthlyEmi(priceAed) : "";

    // Parse Mileage KM
    const mileageKm = parseNumericInt(specsMap.mileage || "", 0);

    // Parse Make & Model
    const titleParts = cleanTitle.split(/\s+/);
    const twoWordMakes = ["Land Rover", "Range Rover", "Mercedes-Benz", "Alfa Romeo", "Aston Martin", "Rolls Royce", "Great Wall"];
    let make = titleParts[0] || "";
    let model = titleParts.slice(1).join(" ");
    for (const twm of twoWordMakes) {
      if (cleanTitle.toLowerCase().startsWith(twm.toLowerCase())) {
        make = twm;
        model = cleanTitle.slice(twm.length).trim();
        break;
      }
    }
    if (make.toLowerCase() === "range rover") {
      make = "Land Rover";
      model = cleanTitle;
    }

    const spec =
      specsMap.region ||
      specsMap["regional specs"] ||
      (/canadian/i.test(subtitle) ? "Canadian Specs" : "GCC Specs");
    const trim = specsMap.trim || specsMap.edition || subtitle.split("|")[0]?.trim() || "";
    const transmission = (specsMap.transmission || "Automatic")
      .replace(/\s*Transmission$/i, "")
      .trim();
    const exteriorColor = specsMap["exterior color"] || "";
    const interiorColor = specsMap["interior color"] || "";
    const category = inferCarCategory(cleanTitle, specsMap);

    // Parse Gallery Attachment IDs
    const galRaw = String(meta.car_gallery || "");
    const galIds = [...galRaw.matchAll(/"(\d+)"|i:\d+;i:(\d+)/g)].map(
      (x) => x[1] || x[2]
    );
    const galleryUrls = [];
    for (const aid of galIds) {
      const guid = attachmentsById.get(String(aid));
      const rewritten = rewriteWpUploadUrl(guid, "");
      if (rewritten && !galleryUrls.includes(rewritten)) {
        galleryUrls.push(rewritten);
      }
    }
    if (galleryUrls.length === 0 && meta._thumbnail_id) {
      const thumbUrl = rewriteWpUploadUrl(
        attachmentsById.get(String(meta._thumbnail_id)),
        ""
      );
      if (thumbUrl) galleryUrls.push(thumbUrl);
    }
    const coverImage = galleryUrls[0] || "/images/car-porsche-macan.webp";

    // Parse About Paragraphs
    const aboutParagraphs = stripTagsToParagraphs(meta.car_description || "")
      .split(/\n+/)
      .map((p) => p.trim())
      .filter(Boolean);
    if (aboutParagraphs.length === 0) {
      aboutParagraphs.push(
        `${year} ${cleanTitle} (${spec}) inspected by We The Car Buyers in Al Quoz, Dubai.`
      );
    }

    // Parse Premium Features
    const premiumFeatures = [];
    const featCount = Math.min(
      15,
      Number.parseInt(meta.features || "0", 10) || 10
    );
    for (let i = 0; i < featCount; i++) {
      const fTitle = decodeHtmlEntities(
        meta[`features_${i}_feature_title`] || ""
      ).trim();
      const fDetail = decodeHtmlEntities(
        meta[`features_${i}_feature_description`] || ""
      ).trim();
      if (fTitle) {
        premiumFeatures.push({
          title: fTitle,
          detail: fDetail || "Inspected vehicle feature",
        });
      }
    }

    // Status: only show publicly (`available`) if published AND has a valid AED price > 0
    const status =
      mPost.post_status === "publish" && priceAed > 0 ? "available" : "sold";
    if (status === "available") availableCarCount++;
    else hiddenUnpricedCarCount++;

    const badge =
      /warranty/i.test(subtitle)
        ? "Warranty Included"
        : /service history/i.test(subtitle)
        ? "Full Service History"
        : `${spec}`;

    const createdDate =
      mPost.post_date && !mPost.post_date.startsWith("0000")
        ? mPost.post_date
        : "2026-09-01 10:00:00";

    carLines.push(
      `INSERT INTO \`${PREFIX}cars\` (`,
      `  \`legacy_key\`, \`slug\`, \`title\`, \`subtitle\`, \`make\`, \`model\`, \`year\`,`,
      `  \`category\`, \`status\`, \`featured_on_home\`, \`price_aed\`, \`monthly_emi\`,`,
      `  \`mileage_km\`, \`spec\`, \`trim\`, \`transmission\`, \`exterior_color\`,`,
      `  \`interior_color\`, \`location\`, \`badge\`, \`cover_image\`, \`gallery_json\`,`,
      `  \`about_json\`, \`premium_features_json\`, \`detailed_specs_json\`, \`sort_order\`, \`created_at\``,
      `) VALUES (`,
      `  ${sqlVal(`wp-motor-${mPost.ID}`)}, ${sqlVal(desiredSlug)}, ${sqlVal(cleanTitle.slice(0, 180))}, ${sqlVal(subtitle.slice(0, 255))}, ${sqlVal(make.slice(0, 80))}, ${sqlVal(model.slice(0, 100))}, ${year},`,
      `  ${sqlVal(category)}, ${sqlVal(status)}, 0, ${priceAed}, ${sqlVal(monthlyEmi)},`,
      `  ${mileageKm}, ${sqlVal(spec.slice(0, 80))}, ${sqlVal(trim.slice(0, 160))}, ${sqlVal(transmission.slice(0, 80))}, ${sqlVal(exteriorColor.slice(0, 80))},`,
      `  ${sqlVal(interiorColor.slice(0, 80))}, 'Al Quoz, Dubai', ${sqlVal(badge.slice(0, 90))}, ${sqlVal(coverImage)}, ${sqlVal(JSON.stringify(galleryUrls))},`,
      `  ${sqlVal(JSON.stringify(aboutParagraphs))}, ${sqlVal(JSON.stringify(premiumFeatures))}, ${sqlVal(JSON.stringify(detailedSpecs))}, 50, ${sqlVal(createdDate)}`,
      `) ON DUPLICATE KEY UPDATE`,
      `  \`price_aed\` = IF(\`price_aed\` > 0, \`price_aed\`, VALUES(\`price_aed\`)),`,
      `  \`monthly_emi\` = IF(\`monthly_emi\` != '', \`monthly_emi\`, VALUES(\`monthly_emi\`)),`,
      `  \`mileage_km\` = IF(\`mileage_km\` > 0, \`mileage_km\`, VALUES(\`mileage_km\`)),`,
      `  \`about_json\` = VALUES(\`about_json\`),`,
      `  \`premium_features_json\` = VALUES(\`premium_features_json\`),`,
      `  \`detailed_specs_json\` = VALUES(\`detailed_specs_json\`);`,
      ""
    );
    carCount++;
  }

  fs.writeFileSync(
    path.join(OUT_DIR, "03_cars.sql"),
    carLines.join("\n"),
    "utf8"
  );

  // ==========================================================================
  // FILE 4: `04_leads.sql` (1,003 Genuine Historical Seller Valuation Leads)
  // ==========================================================================
  const leadLines = [
    "-- ============================================================================",
    "-- WE THE CAR BUYERS — HISTORICAL SELLER VALUATION LEADS (`04_leads.sql`)",
    `-- Target table: \`${PREFIX}leads\``,
    "-- Imports genuine Seller Valuation (Form 3722) & Home Inspection (Form 3884) leads",
    "-- from Feb 2024 – Nov 2026 as `status = 'archived'` so they do not clutter New Leads.",
    "-- Safe to re-run: checks `subject` marker to prevent duplicate rows.",
    "-- ============================================================================",
    "",
    "SET NAMES utf8mb4;",
    "SET time_zone = '+04:00';",
    "",
  ];

  let leadCount = 0;
  const sortedEntries = [...wpformsEntries].sort(
    (a, b) => Number(a.entry_id) - Number(b.entry_id)
  );

  for (const entry of sortedEntries) {
    const formId = String(entry.form_id);
    if (formId !== "3722" && formId !== "3884") continue;

    let fields = {};
    try {
      fields = JSON.parse(entry.fields || "{}");
    } catch {
      continue;
    }

    const rawJson = JSON.stringify(fields);
    if (/https?:\/\//i.test(rawJson)) continue;

    if (formId === "3722") {
      const fullName = String(fields["11"]?.value || "").trim();
      const phone = String(fields["13"]?.value || "").trim();
      const email = String(fields["12"]?.value || "").trim();
      if (!fullName || /^[A-Za-z]{16,}$/.test(fullName)) continue;
      if (/^(test@test\.com|.*@example\.com)$/i.test(email)) continue;
      if (phone.replace(/\D/g, "").length < 7) continue;

      const make = String(fields["5"]?.value || "").trim();
      const year = String(fields["6"]?.value || "").trim();
      const model = String(fields["7"]?.value || "").trim();
      const carDetails = String(fields["8"]?.value || "").trim();
      const mileage = String(fields["9"]?.value || "").trim();
      const carOption = String(fields["10"]?.value || "").trim();

      const msgParts = [];
      if (carOption) msgParts.push(`Option: ${carOption}`);
      if (carDetails) msgParts.push(`Details: ${carDetails}`);
      const message = msgParts.join(" | ") || null;
      const subjectTag = `WP Valuation Lead #${entry.entry_id}`;
      const createdAt = entry.date || "2025-01-01 12:00:00";

      leadLines.push(
        `INSERT INTO \`${PREFIX}leads\` (`,
        `  \`lead_type\`, \`full_name\`, \`phone\`, \`email\`, \`car_make\`, \`car_model\`,`,
        `  \`car_year\`, \`mileage_km\`, \`emirate\`, \`subject\`, \`message\`,`,
        `  \`status\`, \`email_notified\`, \`created_at\``,
        `) SELECT`,
        `  'valuation', ${sqlVal(fullName.slice(0, 160))}, ${sqlVal(phone.slice(0, 60))}, ${sqlVal(email.slice(0, 190))}, ${sqlVal(make.slice(0, 80))}, ${sqlVal(model.slice(0, 100))},`,
        `  ${sqlVal(year.slice(0, 16))}, ${sqlVal(mileage.slice(0, 40))}, 'Dubai', ${sqlVal(subjectTag)}, ${sqlVal(message)},`,
        `  'archived', 1, ${sqlVal(createdAt)}`,
        `FROM DUAL WHERE NOT EXISTS (`,
        `  SELECT 1 FROM \`${PREFIX}leads\` WHERE \`subject\` = ${sqlVal(subjectTag)}`,
        `);`
      );
      leadCount++;
    } else if (formId === "3884") {
      const fullName = String(fields["11"]?.value || "").trim();
      const phone = String(fields["13"]?.value || "").trim();
      const email = String(fields["12"]?.value || "").trim();
      const carDetails = String(fields["25"]?.value || "").trim();
      if (!fullName || phone.replace(/\D/g, "").length < 7) continue;

      const subjectTag = `WP Home Inspection #${entry.entry_id}`;
      const createdAt = entry.date || "2025-01-01 12:00:00";

      leadLines.push(
        `INSERT INTO \`${PREFIX}leads\` (`,
        `  \`lead_type\`, \`full_name\`, \`phone\`, \`email\`, \`emirate\`, \`subject\`, \`message\`,`,
        `  \`status\`, \`email_notified\`, \`created_at\``,
        `) SELECT`,
        `  'valuation', ${sqlVal(fullName.slice(0, 160))}, ${sqlVal(phone.slice(0, 60))}, ${sqlVal(email.slice(0, 190))}, 'Dubai', ${sqlVal(subjectTag)}, ${sqlVal(carDetails || null)},`,
        `  'archived', 1, ${sqlVal(createdAt)}`,
        `FROM DUAL WHERE NOT EXISTS (`,
        `  SELECT 1 FROM \`${PREFIX}leads\` WHERE \`subject\` = ${sqlVal(subjectTag)}`,
        `);`
      );
      leadCount++;
    }
  }

  fs.writeFileSync(
    path.join(OUT_DIR, "04_leads.sql"),
    leadLines.join("\n"),
    "utf8"
  );

  // ==========================================================================
  // FILE 5: `05_valuation_makes.sql` (30 Additional UAE Car Makes + Models)
  // ==========================================================================
  const EXTRA_UAE_MAKES_MODELS = {
    Infiniti: ["QX80", "QX60", "QX50", "QX55", "Q50", "Q60"],
    Mitsubishi: ["Pajero", "Montero Sport", "Outlander", "ASX", "Eclipse Cross", "Attrage", "L200"],
    Jeep: ["Wrangler", "Grand Cherokee", "Gladiator", "Compass", "Cherokee"],
    Dodge: ["Charger", "Challenger", "Durango", "RAM 1500"],
    Volkswagen: ["Touareg", "Teramont", "Tiguan", "Golf R", "Golf GTI", "Passat"],
    Mazda: ["CX-9", "CX-90", "CX-5", "CX-30", "Mazda 6", "Mazda 3"],
    Chery: ["Tiggo 8 Pro", "Tiggo 7 Pro", "Tiggo 4 Pro", "Arrizo 8"],
    Changan: ["UNI-K", "UNI-T", "UNI-V", "CS95", "CS85", "CS75 Plus", "Eado Plus"],
    GAC: ["GS8", "Emkoo", "Empow", "GS3 Emzoom", "GN8"],
    Exeed: ["VX", "TXL", "RX", "LX"],
    BAIC: ["BJ40", "BJ80", "BJ60", "X7", "U5 Plus"],
    Hongqi: ["E-HS9", "HS5", "HS7", "H9", "H5", "Ousado"],
    "Great Wall": ["Tank 300", "Tank 500", "Poer"],
    Volvo: ["XC90", "XC60", "XC40", "S90"],
    Jaguar: ["F-Pace", "E-Pace", "F-Type", "XF"],
    Cadillac: ["Escalade", "XT6", "XT5", "XT4", "CT5"],
    Lincoln: ["Navigator", "Aviator", "Nautilus", "Corsair"],
    Genesis: ["GV80", "GV70", "G80", "G70", "G90"],
    Suzuki: ["Jimny", "Grand Vitara", "Swift", "Ciaz", "Ertiga"],
    Subaru: ["WRX", "Forester", "Outback", "Crosstrek", "BRZ"],
    Renault: ["Koleos", "Duster", "Arkana", "Megane"],
    Peugeot: ["3008", "5008", "2008", "508", "Landtrek"],
    Skoda: ["Kodiaq", "Karoq", "Octavia", "Superb", "Kushaq"],
    Mini: ["Cooper", "Countryman", "Clubman"],
    Ram: ["1500", "1500 TRX", "2500"],
    Isuzu: ["D-Max", "MU-X"],
    Polestar: ["Polestar 2", "Polestar 3", "Polestar 4"],
    Fiat: ["500", "500X", "Abarth 595"],
    McLaren: ["720S", "Artura", "GT", "570S"],
    "Rolls-Royce": ["Cullinan", "Ghost", "Wraith", "Phantom"],
  };

  const makeLines = [
    "-- ============================================================================",
    "-- WE THE CAR BUYERS — ADDITIONAL UAE CAR MAKES & MODELS (`05_valuation_makes.sql`)",
    `-- Target table: \`${PREFIX}valuation_makes\``,
    "-- Adds 30 popular UAE car brands from the WordPress Valuation Form with UAE models.",
    "-- Preserves any custom models you may have already edited in `/admin/valuation-options`.",
    "-- ============================================================================",
    "",
    "SET NAMES utf8mb4;",
    "SET time_zone = '+04:00';",
    "",
  ];

  let sortIdx = 30;
  for (const [makeName, models] of Object.entries(EXTRA_UAE_MAKES_MODELS)) {
    makeLines.push(
      `INSERT INTO \`${PREFIX}valuation_makes\` (`,
      `  \`make_name\`, \`models_json\`, \`is_active\`, \`sort_order\``,
      `) VALUES (`,
      `  ${sqlVal(makeName)}, ${sqlVal(JSON.stringify(models))}, 1, ${sortIdx}`,
      `) ON DUPLICATE KEY UPDATE`,
      `  \`is_active\` = 1;`,
      ""
    );
    sortIdx++;
  }

  fs.writeFileSync(
    path.join(OUT_DIR, "05_valuation_makes.sql"),
    makeLines.join("\n"),
    "utf8"
  );

  // ==========================================================================
  // FILE 6: `06_faqs.sql` (Unique WordPress FAQs from Page 3741)
  // ==========================================================================
  const WP_UNIQUE_FAQS = [
    {
      legacyKey: "wp-faq-behalf",
      category: "Documents & Ownership",
      question: "Can I sell a car on behalf of a family member or friend?",
      answer:
        "Yes, you can. You will need a signed authorization letter (or official UAE Power of Attorney) from the registered vehicle owner along with valid UAE government-issued Emirates IDs for both the vehicle owner and the person completing the sale on their behalf.",
      showOnHome: 0,
      showOnSell: 1,
      sortOrder: 40,
    },
    {
      legacyKey: "wp-faq-non-runner",
      category: "Vehicle Eligibility",
      question: "My car is a non-runner or damaged. Will you still buy it?",
      answer:
        "Yes, we purchase non-running, accident-affected, or mechanically faulty vehicles following a physical inspection. For non-functional cars that cannot be driven to our Al Quoz Car Buying Centre, simply contact us to schedule a home/recovery inspection appointment.",
      showOnHome: 0,
      showOnSell: 1,
      sortOrder: 41,
    },
    {
      legacyKey: "wp-faq-import-cars",
      category: "Vehicle Eligibility",
      question: "Do you buy non-GCC or imported specification cars?",
      answer:
        "Yes. In addition to GCC-spec vehicles, we evaluate and buy American, European, Canadian, Japanese, and Chinese import specification cars registered in the UAE after factoring specification and history into our physical inspection.",
      showOnHome: 0,
      showOnSell: 1,
      sortOrder: 42,
    },
    {
      legacyKey: "wp-faq-payment-guarantee",
      category: "Payment & Security",
      question: "How can I be sure that my payment is secure?",
      answer:
        "Every purchase is backed by an official, legally binding We The Car Buyers purchase agreement outlining all transaction terms before ownership transfer. You receive instant cash in hand or verify cleared bank transfer funds prior to handing over your vehicle.",
      showOnHome: 0,
      showOnSell: 0,
      sortOrder: 43,
    },
  ];

  const faqLines = [
    "-- ============================================================================",
    "-- WE THE CAR BUYERS — WORDPRESS ADDITIONAL FAQS (`06_faqs.sql`)",
    `-- Target table: \`${PREFIX}faqs\``,
    "-- Imports unique customer FAQs from WordPress Page #3741.",
    "-- ============================================================================",
    "",
    "SET NAMES utf8mb4;",
    "SET time_zone = '+04:00';",
    "",
  ];

  for (const faq of WP_UNIQUE_FAQS) {
    faqLines.push(
      `INSERT INTO \`${PREFIX}faqs\` (`,
      `  \`legacy_key\`, \`category\`, \`question\`, \`answer\`,`,
      `  \`show_on_home\`, \`show_on_sell_page\`, \`is_active\`, \`sort_order\``,
      `) VALUES (`,
      `  ${sqlVal(faq.legacyKey)}, ${sqlVal(faq.category)}, ${sqlVal(faq.question)}, ${sqlVal(faq.answer)},`,
      `  ${faq.showOnHome}, ${faq.showOnSell}, 1, ${faq.sortOrder}`,
      `) ON DUPLICATE KEY UPDATE`,
      `  \`category\` = VALUES(\`category\`),`,
      `  \`question\` = VALUES(\`question\`),`,
      `  \`answer\` = VALUES(\`answer\`);`,
      ""
    );
  }

  fs.writeFileSync(
    path.join(OUT_DIR, "06_faqs.sql"),
    faqLines.join("\n"),
    "utf8"
  );

  console.log("3/3 Extraction complete! Summary of generated SQL files:");
  const filesSummary = [
    ["01_blogs.sql", `${blogCount} clean UAE blog articles`],
    ["02_reviews.sql", `${preparedReviews.length} verified reviews (${sortedGoogle.length} Google Maps + ${preparedReviews.length - sortedGoogle.length} website)`],
    ["03_cars.sql", `${carCount} vehicles (${availableCarCount} priced available + ${hiddenUnpricedCarCount} unpriced/draft saved as sold)`],
    ["04_leads.sql", `${leadCount} genuine historical seller leads`],
    ["05_valuation_makes.sql", `${Object.keys(EXTRA_UAE_MAKES_MODELS).length} additional UAE car makes & models`],
    ["06_faqs.sql", `${WP_UNIQUE_FAQS.length} unique WordPress FAQs`],
  ];

  for (const [fname, desc] of filesSummary) {
    const fpath = path.join(OUT_DIR, fname);
    const kb = (fs.statSync(fpath).size / 1024).toFixed(1);
    console.log(`  - ${fname.padEnd(24)} (${kb.padStart(7)} KB) -> ${desc}`);
  }
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
