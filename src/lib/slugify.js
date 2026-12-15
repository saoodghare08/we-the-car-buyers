export function slugifyText(input) {
  return String(input || "")
    .toLowerCase()
    .normalize("NFKD")
    .replace(/[\u0300-\u036f]/g, "")
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "")
    .slice(0, 175);
}

export function parseNumericInt(value, fallback = 0) {
  if (typeof value === "number" && Number.isFinite(value)) {
    return Math.max(0, Math.round(value));
  }
  const digits = String(value || "").replace(/[^0-9]/g, "");
  if (!digits) return fallback;
  const parsed = Number.parseInt(digits, 10);
  return Number.isFinite(parsed) ? parsed : fallback;
}

export function formatAedPrice(priceAed) {
  const num = parseNumericInt(priceAed, 0);
  return `AED ${num.toLocaleString("en-US")}`;
}

export function estimateMonthlyEmi(priceAed) {
  const num = parseNumericInt(priceAed, 0);
  if (num <= 0) return "";
  // Typical UAE 20% down payment over 60 months (~3.49% flat finance rate)
  const principal = num * 0.8;
  const totalWithInterest = principal * (1 + 0.0349 * 5);
  const monthly = Math.round(totalWithInterest / 60 / 10) * 10;
  return `AED ${monthly.toLocaleString("en-US")}/mo`;
}

export function formatMileageKm(mileageKm) {
  const num = parseNumericInt(mileageKm, 0);
  return `${num.toLocaleString("en-US")} km`;
}

export function formatDisplayDate(dateInput = new Date()) {
  const dt = dateInput instanceof Date ? dateInput : new Date(dateInput);
  const validDate = Number.isNaN(dt.getTime()) ? new Date() : dt;
  return validDate.toLocaleDateString("en-US", {
    month: "long",
    day: "numeric",
    year: "numeric",
  });
}

export function estimateReadTime(sections = [], excerpt = "") {
  const sectionWords = Array.isArray(sections)
    ? sections
        .map((s) => `${s?.heading || ""} ${s?.body || ""}`)
        .join(" ")
    : "";
  const totalWords = `${excerpt || ""} ${sectionWords}`
    .trim()
    .split(/\s+/)
    .filter(Boolean).length;
  const minutes = Math.max(2, Math.ceil(totalWords / 190));
  return `${minutes} min read`;
}

export function safeJsonParse(raw, fallback) {
  if (raw === null || raw === undefined) return fallback;
  if (typeof raw === "object") return raw;
  try {
    const parsed = JSON.parse(String(raw));
    return parsed ?? fallback;
  } catch {
    return fallback;
  }
}

