/**
 * Shared text & blog section sanitizer to remove all claims/mentions of
 * purchasing damaged, accident-damaged, non-runner, non-running, non-working,
 * non-functional, scrap, or insurance write-off vehicles from blog articles
 * and FAQs (used both for `01_blogs.sql` and live MySQL auto-cleanup).
 */

export const REMOVED_BLOG_SLUGS = [
  "selling-your-old-or-unwanted-car-without-repairs",
];

const EXACT_TEXT_REPLACEMENTS = [
  // 1. what-affects-your-cars-resale-value-in-the-uae
  [
    "• Buy Any Car Condition: Whether your vehicle is damaged, under finance, or non-functional, we offer fair prices and quick transactions.",
    "• Financed & Corporate Vehicles Welcome: Whether your vehicle is GCC-spec, imported, or under active bank finance, we offer fair prices and quick transactions.",
  ],
  [
    "Will selling a damaged car reduce its resale value?\n\nYes, damage can lower your car’s value. However, companies like We The Car Buyers purchase cars in all conditions, including damaged or non-functional vehicles, offering fair prices.\n",
    "",
  ],

  // 2. top-things-to-do-before-you-sell-your-car-for-cash-today-in-the-uae
  [
    "\n\nEven if your car is damaged or not running, we buy it after inspection. That’s our promise of buying all cars regardless of make, model, mileage, or condition.",
    "",
  ],
  [
    "• Buy cars under bank finance or damaged condition",
    "• Buy cars under active UAE bank finance or corporate registration",
  ],
  [
    "Can I sell a non-running car?\n\nYes! We buy damaged or non-functional vehicles after inspection.\n",
    "",
  ],

  // 3. sell-my-car-in-dubai
  [
    "Whether your car is brand new, slightly used, damaged, or no longer running — we’re interested.\nHere’s what we buy:\n\n• Used cars with high mileage\n\n• Accident-damaged cars\n\n• Cars with engine or transmission problems\n\n• Cars with expired registration\n\n• Mortgaged or financed cars (we’ll help clear the loan)\n\n• Luxury and premium vehicles\n\n• Old cars that won’t pass RTA tests",
    "Whether your car is nearly new, well-maintained, or under active bank finance — we’re interested.\nHere’s what we buy:\n\n• GCC-spec and imported SUVs, sedans, and coupes\n\n• Mortgaged or financed cars (we’ll help clear the loan)\n\n• Luxury, executive, and Chinese brand vehicles\n\n• Corporate and fleet-registered cars\n\n• Well-kept daily drivers across all mileage ranges",
  ],
  [
    "\n\nSo, even if your car seems unsellable, give us a call — we’ll make you a genuine offer and handle everything.",
    "",
  ],
  [
    "We buy all cars in Dubai—used, damaged, or financed.",
    "We buy used and financed cars in Dubai.",
  ],

  // 4. instant-car-selling-dubai
  [
    "Even non-running cars can fetch a great price. ",
    "",
  ],

  // 5. dubai-car-inspection-service
  [
    "Whether your car is brand-new, used, damaged, or even under bank finance—we’ll buy it.",
    "Whether your car is nearly new, pre-owned, or under active bank finance—we’ll buy it.",
  ],
  [
    "One of the biggest advantages of using our Dubai car inspection service is that we buy every kind of car—regardless of age, model, mileage, or condition. Whether it’s a luxury SUV, an old sedan, a hatchback, or a commercial vehicle—we’re interested. Even if your car is under loan, non-functional, or slightly damaged, we’ll make a fair offer and handle everything legally and smoothly.",
    "One of the biggest advantages of using our Dubai car inspection service is that we evaluate a wide variety of vehicles across makes, models, and specifications. Whether it’s a luxury SUV, executive sedan, hatchback, or corporate fleet vehicle—even if your car is still under bank loan—we’ll make a fair market offer and handle everything legally and smoothly.",
  ],
  [
    "We buy all makes, models, and conditions—even non-working cars.",
    "We buy a wide range of well-kept makes and models, including GCC-spec, imported, and bank-financed vehicles.",
  ],

  // 6. sell-my-car-fast-safe-easy
  [
    "• Acceptance of cars in any condition— financed, or non-running",
    "• Acceptance of GCC-spec, imported, and bank-financed cars",
  ],
  [
    "Accepting All Conditions\n\nMany buyers reject cars that are financed. We The Car Buyers accept all cars regardless of condition. Whether your vehicle is old, has outstanding loans, or isn’t running, you can still sell your car fast, safe, and easy with We The Car Buyers.",
    "Financed & Fleet Cars Welcome\n\nMany private buyers hesitate when a vehicle has active bank finance. Whether your vehicle is a recent model, higher-mileage daily driver, or has an outstanding UAE auto loan, you can still sell your car fast, safe, and easy with We The Car Buyers.",
  ],
  [
    "Will my car be accepted if it is financed or not running?\n\nYes. They buy cars in any condition, including those with finance or outstanding loans.",
    "Will my car be accepted if it is still under bank finance?\n\nYes. We buy financed cars and coordinate directly with UAE banks to settle outstanding auto loans.",
  ],

  // 7. sell-car-under-loan-uae
  [
    "Valuation considers make, model, year, condition, mileage, and whether the car is running or damaged. In many cases, companies buy cars in any condition, even if under loan, non-running.",
    "Valuation considers make, model, year, specification, service history, overall condition, and mileage—including vehicles under active UAE bank finance.",
  ],

  // 8. sell-used-car-dubai
  [
    "You bring us your car (or we come to you), and we buy it on the spot, regardless of its condition.",
    "You bring us your car (or we come to you), and we buy it on the spot at a fair market price.",
  ],
  [
    "• ✅ We buy any car , any condition",
    "• ✅ We buy GCC-spec, imported & financed cars",
  ],
  [
    "Absolutely any vehicle — from daily drivers to luxury sedans and even non-running cars. We buy:\n\n• Sedans, SUVs, pickups, and coupes\n\n• Cars with high mileage\n\n• Vehicles with accident damage\n\n• Cars under bank finance\n\n• Japanese, German, American, and all other brands\n\nWhether you’re upgrading, relocating, or simply decluttering, we’re ready to make you an offer — no matter your car’s condition.",
    "From daily drivers to luxury SUVs and executive sedans, we buy:\n\n• Sedans, SUVs, pickups, and coupes\n\n• GCC-spec and imported vehicles\n\n• Cars under active UAE bank finance\n\n• Japanese, German, American, Korean, and Chinese brands\n\nWhether you’re upgrading, relocating, or simplifying your garage, we’re ready to make you a competitive offer.",
  ],

  // 9. cash-for-cars-uae
  [
    "2. We Buy Cars in Any Condition\n\nWhether your car is brand new, a few years old, or even damaged and non-functional, we buy it. No matter the make or model, we guarantee a competitive price.",
    "2. Wide Range of Makes & Financed Cars\n\nWhether your car is nearly new, a few years old, or still under active UAE bank finance, we evaluate it transparently and offer a competitive market price.",
  ],
  [
    "Can I sell a car that has mechanical issues?\nYes! We buy cars in any condition — running or not.\n\n",
    "",
  ],

  // 10. what-really-happens-when-you-sell-your-car-for-cash
  [
    "\n\n• Whether the car runs or not\n\n• Any major damage or missing parts",
    "\n\n• Service history and regional specifications",
  ],
  [
    "Unlike private buyers, cash\u00a0for\u00a0cars\u00a0companies\u00a0aren’t\u00a0only interested in cars that look perfect. Old vehicles, accident-damaged\u00a0cars\u00a0and even non-running cars still have value.",
    "Unlike private classified buyers who can take weeks to decide, professional car buyers evaluate your vehicle promptly against live UAE market demand.",
  ],
  [
    "\n\n• Scrap metal\u00a0value, if\u00a0the car is no longer roadworthy\n\n• Reusable parts that can be recycled or resold\n\nEven if your car\u00a0won’t\u00a0start, it may still be worth more than you think. Engines, catalytic converters, panels, wheels, and electronics can all hold value. This is why cars that seem “useless” to private buyers can still attract fair cash offers.",
    "\n\n• Verified service records, specification, and overall upkeep",
  ],
  [
    "• Acceptance of vehicles in almost any condition",
    "• Direct bank loan settlement and RTA transfer handling",
  ],
  [
    "If your car is old, damaged, non-running, or simply no longer worth the effort of private selling,\u00a0a cash\u00a0for\u00a0cars service is a clear, reliable solution.",
    "If you want to skip weeks of private classified listings and time-consuming negotiations, a professional cash car buying service is a clear, reliable solution.",
  ],

  // 11. 5-reasons-to-choose-a-professional-cash-buyer-instead
  [
    "The focus is on real market value, usable parts, condition, and resale potential, not perfection.\n\nThis means:\n\n• Older vehicles are still considered\n\n• High-mileage cars are not\u00a0immediately\u00a0rejected\n\n• Minor damage does not end the conversation\n\n• Non-running or underperforming cars still have value",
    "The focus is on real market value, service history, specification, and resale demand.\n\nThis means:\n\n• Multiple model years and trims are considered\n\n• Higher-mileage daily drivers are evaluated fairly\n\n• Financed and corporate vehicles are handled smoothly",
  ],

  // 12. sell-your-car-fast-in-dubai-step-by-step-process-explained
  [
    "\n\n• Do car buyers purchase damaged vehicles?\n\nMany professional buyers purchase vehicles in various conditions, including damaged or non-running cars.",
    "",
  ],
  [
    '{\n"@type": "Question",\n"name": "Do car buyers purchase damaged vehicles?",\n"acceptedAnswer": {\n"@type": "Answer",\n"text": "Many professional buyers purchase vehicles in various conditions, including damaged or non-running cars."\n}\n},\n',
    "",
  ],

  // 13. sell-car-for-cash-dubai-today-a-simple-guide-to-getting-the-best-deal
  [
    "\nIs it possible to sell a damaged car for cash in Dubai?\nYes, many buyers consider damaged or older vehicles. The final offer depends on repair costs, vehicle condition, usable parts, and overall market demand.",
    "",
  ],
  [
    '{\n"@type": "Question",\n"name": "Is it possible to sell a damaged car for cash in Dubai?",\n"acceptedAnswer": {\n"@type": "Answer",\n"text": "Yes, many buyers consider damaged or older vehicles. The final offer depends on repair costs, vehicle condition, usable parts, and overall market demand."\n}\n},\n',
    "",
  ],

  // 14. best-selling-cars-uae-2025
  [
    "We buy any car, in any condition, across all emirates in the UAE.",
    "We buy well-kept GCC-spec, imported, and bank-financed cars across all emirates in the UAE.",
  ],
];

const REMOVED_SECTION_HEADING_PATTERNS = [
  /even if it[’']s damaged/i,
  /damaged or non-?runner/i,
];

const HEADING_RENAMES = [
  [
    "We Buy All Types of Cars — Any Condition, Any Brand",
    "We Buy a Wide Range of Makes, Models & Financed Cars",
  ],
  [
    "We Buy All Cars, in Any Condition",
    "We Buy GCC-Spec, Imported & Bank-Financed Cars",
  ],
];

export function sanitizeTextString(input) {
  if (typeof input !== "string" || !input) return input;
  let out = input;
  for (const [target, replacement] of EXACT_TEXT_REPLACEMENTS) {
    if (out.includes(target)) {
      out = out.replaceAll(target, replacement);
    }
    // Also handle CRLF or straight-apostrophe variants
    const straightTarget = target.replaceAll("’", "'");
    if (straightTarget !== target && out.includes(straightTarget)) {
      out = out.replaceAll(straightTarget, replacement);
    }
  }
  return out;
}

export function sanitizeBlogSections(sections = []) {
  if (!Array.isArray(sections)) return [];
  const cleaned = [];

  for (const sec of sections) {
    let heading = String(sec?.heading || "");
    let body = String(sec?.body || "");

    if (REMOVED_SECTION_HEADING_PATTERNS.some((re) => re.test(heading))) {
      continue;
    }

    for (const [oldH, newH] of HEADING_RENAMES) {
      if (heading.trim() === oldH) {
        heading = newH;
      }
    }

    heading = sanitizeTextString(heading);
    body = sanitizeTextString(body);

    // Strip embedded raw schema.org FAQ JSON-LD blocks that WordPress pasted into visible section text
    body = body.replace(/\n*\{\s*"@context"\s*:\s*"https:\/\/schema\.org"[\s\S]*$/m, "").trim();

    if (heading || body) {
      cleaned.push({ heading, body });
    }
  }

  return cleaned;
}

export function sanitizeBlogRecord(blog) {
  const sections = sanitizeBlogSections(blog.sections || []);
  const excerpt = sanitizeTextString(blog.excerpt || "");
  const metaTitle = sanitizeTextString(blog.metaTitle || blog.meta_title || "");
  const metaDescription = sanitizeTextString(
    blog.metaDescription || blog.meta_description || ""
  );
  const title = sanitizeTextString(blog.title || "");

  return {
    ...blog,
    title,
    excerpt,
    sections,
    metaTitle,
    metaDescription,
  };
}
