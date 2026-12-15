# Project Constitution & Design Engineering Guidelines (`agent.md`)

## 1. Core Mandate: Anti-"AI Slob" Design Policy

> **CRITICAL DIRECTIVE:** Under NO circumstances should this codebase generate or adopt generic, lazy, or cookie-cutter "AI Slob" design patterns. Every interface must reflect high-craft **Design Engineering** tailored specifically to the UAE automotive marketplace.

---

## 2. Prohibited "AI Slob" Anti-Patterns (Blacklist)

Do **NOT** implement the following clichés:

1. **The Cliché SaaS Purple/Indigo Mesh Gradient:**
   * ❌ No `bg-gradient-to-r from-purple-600 via-pink-500 to-indigo-500` glowing blur blobs (`blur-3xl opacity-30`) scattered aimlessly behind hero sections.
   * ❌ No generic "futuristic" neon glowing borders without physical purpose.

2. **The Mindless Bento Grid:**
   * ❌ No arbitrarily sliced grid boxes with random floating icons just to fill space.
   * ❌ No cards containing 1 icon + 1 generic title + 1 vague 3-word description.

3. **Generic Corporate / AI Copy:**
   * ❌ No slogans like *"Revolutionize Your Journey"*, *"Elevate Your Car Experience"*, *"Supercharge Your Vehicle Sale"*.
   * ✅ Use direct, authoritative, market-specific copy: *"Instant Car Valuation in Dubai"*, *"Sell Your GCC-Spec Car in 20 Minutes"*, *"Instant Bank Transfer or Cash on the Spot at Al Quoz"*.

4. **Floating Icon Syndrome:**
   * ❌ No repetitive 3-column rows where every card is just a Lucide icon trapped in a pastel rounded rectangle (`bg-blue-50 text-blue-600 rounded-2xl p-4`).

5. **Sterile, Low-Contrast Interfaces:**
   * ❌ No unreadable light-gray text on white backgrounds (`text-gray-400`).
   * ❌ No floaty, ungrounded cards with hazy, massive drop shadows (`shadow-2xl`) that lack border definition.

6. **Broken Mobile Forms:**
   * ❌ No multi-step forms with tiny click targets, inaccessible dropdowns, or sluggish inputs on mobile devices.

---

## 3. The Design Engineering Standard

Design Engineering bridges visual prestige with software precision. Every component must be built with structural rigor, intentional typography, tactile feedback, and automotive domain authenticity.

### A. Aesthetic Direction: Precision Automotive & High-Trust Commerce
* **Vibe:** Precision-machined, authoritative, transparent, and swift. Anchored by the official **WE THE CAR BUYERS** shield crest logo (sports car silhouette + handshake emblem).
* **Official Brand Palette:**
  * **Primary Brand Crimson:** `#9C2F2A` (exact crimson extracted from the official crest logo; hover `#822420`; lifted dark-surface highlight `#E04840`).
  * **Primary Brand Carbon:** `#111317` (authoritative automotive carbon black matching the crest ink; hover `#22262E`).
  * **Architectural Surfaces:** Pure White (`#FFFFFF`), Alabaster Stone (`#F8F7F5`), and Platinum Stone (`#F2F1EE`) with crisp structural borders (`#E5E4DF` / `#DCDFE4`).
  * **Status Tones:** Precise emerald (`#10B981`) for "Available" / "Instant Cash Paid", brand crimson for active indicators and conversion actions.

### B. Typography & Numerical Precision
* **Headings:** Bold, muscular sans-serif with tight tracking (`tracking-tight` or `tracking-tighter`) conveying engineering confidence.
* **Body:** Highly legible, comfortable line-height (`leading-relaxed`) for technical car terms and selling process guides.
* **Numbers & Metrics:** Use tabular numbers (`font-mono` or `tabular-nums`) for currency (AED), mileage (KM), model years (2020–2025), and inspection timeframes (20 min).

### C. Tactile Micro-Interactions & State Polish
* **Physicality in Buttons:** Buttons should feel engineered—subtle bevel/inner stroke, crisp active states (`active:scale-[0.98]`), micro-haptic feedback feel, clear loading spinners during valuation submissions.
* **Form Inputs:** Tactile input fields with solid borders, clear focus rings (`ring-2 ring-primary/20 border-primary`), distinct error states, and native UAE country code selectors (+971).
* **Speed:** Instant UI transitions (150ms–200ms cubic-bezier). No sluggish, floaty 800ms delays.

### D. Real Automotive Domain Authenticity
* Always use authentic UAE car market data:
  * Currency: **AED** (United Arab Emirates Dirham).
  * Specifications: **GCC Specs**, North American Specs, European Specs.
  * Milestones: **Mulkiya** (Registration card), RTA passing, Al Quoz inspection facility, Bank loan clearance / mortgage settlements.
  * Real models: Land Cruiser 300, Nissan Patrol, Porsche Cayenne, BMW X5, Mercedes G63, Haval, Geely Monjaro, etc.

---

## 4. Technical Architecture Rules

1. **Language & Framework: Pure Modern JavaScript (ES2024+ / JSX)**
   * Built on **Next.js App Router** with pure JavaScript (`.js` / `.jsx`), without TypeScript overhead or type friction.
   * Server Components by default for blistering speed and peak SEO.
   * Client Components (`"use client"`) only where interactive state is required (e.g. Multi-step Valuation Form, Dynamic Filters, Admin dashboard interactions).
2. **Tailwind CSS Utility Discipline:**
   * Compose clean component tokens.
   * Do not write sprawling 50-class unreadable inline chains without structure.
   * Responsive design: Mobile (`< 640px`), Tablet (`640px - 1024px`), Desktop (`> 1024px`) must all receive bespoke layout consideration.
3. **Data Integrity & Form Validation:**
   * Every form input must validate client-side and server-side.
   * Phone numbers must validate format; required fields must give immediate, helpful feedback.
4. **Accessible Semantics (WCAG 2.2 AA):**
   * High contrast ratios on all text.
   * Proper `<label>` elements for every input.
   * Keyboard accessible accordions, modals, and dropdowns.

---

## 5. Definition of Done
A feature or page is only considered complete when:
- [ ] It contains zero generic "AI Slob" filler copy or cliché gradients.
- [ ] It renders flawlessly on mobile touchscreens (tested down to 360px viewport).
- [ ] It includes appropriate loading, error, empty, and success states.
- [ ] It includes metadata and Open Graph tags for rich previews.
- [ ] All interactive elements provide crisp visual feedback upon hover, focus, and click.

