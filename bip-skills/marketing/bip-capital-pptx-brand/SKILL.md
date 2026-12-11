---
name: bip-capital-pptx-brand
version: 2026.1
description: >
  PowerPoint formatting and design skill for BIP Capital (2026 brand). Use this
  skill whenever creating, editing, or formatting any slide deck, presentation,
  .pptx file, or visual design material for BIP Capital or its affiliated entities
  (BIP Ventures, LAGO). Triggers on any mention of "deck," "slides," "presentation,"
  "one-pager," "fact sheet," or references to a .pptx filename. Also triggers when
  the user says "make it branded," "use our template," "format this," or references
  BIP Capital, BIP Ventures, or LAGO by name. Always use this skill alongside the
  base pptx skill — this skill provides the brand layer, the base pptx skill provides
  the build mechanics. This skill supersedes any prior version of the BIP Capital
  brand skill.
---

# BIP Capital — 2026 Design Skill
## PowerPoint Decks, One-Pagers & Visual Design Materials

This skill governs all visual design output for BIP Capital. It is the authoritative
source for colors, typography, layout patterns, strategy-specific color associations,
and content voice. It works as a **brand overlay** on top of Claude's base pptx skill.

When in doubt, rules in THIS file override the base pptx skill's default suggestions.

---

## 1. Brand Color Palette (2026)

The 2026 BIP Capital palette is organized into four tiers: Darks, Mids, Lights, and
Accents. The old orange-dominant palette has been retired. The new system is
navy/slate-dominant with strategy-specific accent families.

### 1.1 Darks (BIP Capital Core — Backgrounds, Text, Structure)

| Name | Hex | Primary Use |
|---|---|---|
| Mirage | `131a22` | Alt dark BG, CTA buttons, darkest surfaces |
| Black Pearl | `1c2331` | Primary dark background (nav, dark slides, section dividers) |
| Ebony Clay | `232b3a` | Surface dark background (content panels on dark slides) |
| Outer Space | `394150` | Border on dark backgrounds |

**Usage rule:** Black Pearl (`1c2331`) is the dominant dark background — equivalent to
the old `1C252C`. Use it for title slides, section dividers, dark content slides.
Ebony Clay is the "lifted" dark surface (cards on dark BG). Mirage is for CTAs.

### 1.2 Mids (Text on Light Backgrounds, Subtle UI)

| Name | Hex | Primary Use |
|---|---|---|
| Nevada | `666d74` | Body text on light backgrounds |
| Santa's Gray | `8c9399` | Subtle/secondary text on any background |
| Silver Slate | `b2bbc4` | Text on dark backgrounds (secondary/muted) |

### 1.3 Lights (Light Backgrounds & Borders)

| Name | Hex | Primary Use |
|---|---|---|
| Timberwolf | `dbd8d3` | Border on light backgrounds |
| Warm White | `faf8f6` | Light background (primary light slide BG) |
| White | `ffffff` | Surface on light backgrounds (cards, callout boxes) |

**Usage rule:** Warm White (`faf8f6`) is the standard light slide background — the
warm off-white seen throughout the BIP website. Pure white is for card/surface fills.

### 1.4 Primary Accents & Shades (Strategy-Neutral)

These are the accent color families. Each strategy has a designated family (see
Section 2). Below are all three weights for each family.

#### Blue Family (Danube) — Private Credit Strategy
| Name | Hex | Weight |
|---|---|---|
| Pattens Blue | `d4e4f0` | Light tint (backgrounds, soft fills) |
| Danube | `74a1c5` | Mid (primary accent for Private Credit) |
| Danube Ink | `3f6481` | Dark/ink (headers, borders, emphasis on dark BG) |

#### Red/Persimmon Family — Venture & Growth Equity Strategy
| Name | Hex | Weight |
|---|---|---|
| Soft Blush | `f2d6d1` | Light tint |
| Persimmon | `c45b4d` | Mid (primary accent for Venture & Growth Equity) |
| Persimmon Ink | `73342c` | Dark/ink |

#### Gold Family — Strategic Acquisitions (Advisor Acquisitions) Strategy
| Name | Hex | Weight |
|---|---|---|
| Parchment | `ede0cc` | Light tint |
| Gold | `ba9052` | Mid (primary accent for Acquisitions) |
| Gold Ink | `6d542f` | Dark/ink |

#### Purple/Heather Family — Portfolio Construction & AI Strategies
| Name | Hex | Weight |
|---|---|---|
| Soft Lilac | `e0d8e4` | Light tint |
| Heather | `9485a6` | Mid (primary accent for Portfolio & AI) |
| Heather Ink | `4d4255` | Dark/ink |

### 1.5 Extended Accents

| Name | Hex | Use |
|---|---|---|
| Spanish Green | `7e9b7a` | Evergreen Equity BDC strategy |
| Juniper | `6f9196` | Evergreen Equity BDC strategy (secondary) |

> **Note:** Polo Blue (`7fadce`) and Rum (`7b5d8e`) are deprecated. Do not use.

---

## 2. Strategy-Specific Color Associations

Each BIP Capital investment strategy has a designated color family. When building
strategy-specific content (one-pagers, strategy slides, fund pages), lead with that
family's mid weight and use the light tint for backgrounds and the ink for headers/emphasis.

| Strategy | Color Family | Mid (Primary) | Light (BG Tint) | Ink (Headers) |
|---|---|---|---|---|
| Private Credit | Blue / Danube | `74a1c5` | `d4e4f0` | `3f6481` |
| Venture & Growth Equity | Persimmon | `c45b4d` | `f2d6d1` | `73342c` |
| Strategic Acquisitions (Advisor Acquisitions) | Gold | `ba9052` | `ede0cc` | `6d542f` |
| Portfolio Construction | Heather / Purple | `9485a6` | `e0d8e4` | `4d4255` |
| AI Strategies | Heather / Purple | `9485a6` | `e0d8e4` | `4d4255` |
| Evergreen Equity BDC | Spanish Green | `7e9b7a` | `d4e2d3`* | `4a5e48`* |

> *Green light tint and ink are approximated — use visual judgment. Spanish Green is
> the definitive mid for this strategy.

### 2.1 Strategy Color Application Rules

1. **Eyebrow labels** for strategy-specific slides use the strategy's mid color
   (e.g., "INCOME STRATEGY" in Danube `74a1c5`, "GROWTH STRATEGY" in Persimmon `c45b4d`).

2. **Strategy cards or section dividers** can use the light tint as background fill
   with the ink color for text/borders.

3. **On dark slides**, use the mid color for strategy accent elements (decorative rules,
   highlight text, icon fills). Ink colors get lost on dark backgrounds.

4. **Multi-strategy slides** (e.g., platform overview) can show all accent colors
   simultaneously — one card per strategy, each in its color family.

5. **Never cross-contaminate.** Do not use Persimmon on a Private Credit slide, Gold
   on a Venture slide, etc. Strategy colors are identifiers, not decoration.

---

## 3. Typography

### 3.1 Font Pairing

| Element | Font | Fallback |
|---|---|---|
| Display / Serif Headers | Chronicle Display | Georgia, serif |
| Body / UI / Labels | Helvetica Neue | Arial, sans-serif |
| Captions / Footnotes | Helvetica Neue | Arial, sans-serif |

> **Important:** The BIP website uses a serif for display headings (dark navy) paired
> with clean sans-serif for body. This pairing must be maintained in all design output.

### 3.2 Size Standards

| Element | Size | Weight | Color Context |
|---|---|---|---|
| Title slide headline | 52–56pt | Bold | White on dark |
| Section header | 36pt | Bold | White on dark; Mirage on light |
| Slide title | 26–30pt | Bold | Black Pearl on light; White on dark |
| Eyebrow / strategy label | 10–11pt | Regular | Strategy mid color; uppercase; letter-spaced |
| Body / description text | 13–14pt | Regular | Nevada (`666d74`) on light; Silver Slate on dark |
| Bullet text | 12–13pt | Regular | Nevada on light; White on dark |
| Stat / metric number | 36–48pt | Bold | Black Pearl on light; Danube/strategy color on dark |
| Metric label | 10–11pt | Regular | Santa's Gray; uppercase; letter-spaced |
| Caption / source | 9pt | Regular/Italic | Santa's Gray on light; Silver Slate on dark |

### 3.3 Typography Rules

1. **Display headers use Chronicle** (or Georgia). Body text uses Helvetica Neue.
   Never use Calibri, Times New Roman, or system defaults.

2. **Left-align all body text.** Center only on title slides, closing slides, and
   single stat callouts.

3. **Eyebrow labels** are uppercase, Helvetica Neue, ~10pt, strategy color or
   Santa's Gray, with character spacing of 0.1–0.15em.

4. **Italic serif** is used on the website for pull quotes and subheads. Mirror
   this in decks: use Chronicle Italic for introductory/framing statements.

5. **Navy (Black Pearl `1c2331`) for all primary heading text on light backgrounds.**
   Nevada (`666d74`) for body/description text. Never use pure black (`000000`)
   for headlines — always use Black Pearl.

---

## 4. Slide Structure & Layout Patterns

All patterns are derived from BIP Capital's 2026 website design language.

### 4.1 Required Slide Types

---

**Title Slide**
- Background: Black Pearl (`1c2331`)
- Headline: Chronicle, 52–56pt, Bold, White
- Subtitle/date/firm: Helvetica Neue, 14–16pt, Silver Slate (`b2bbc4`)
- Accent: Thin horizontal rule in Silver Slate between headline and subtitle
- Logo: Top-left, white version
- Confidentiality: Bottom-right, 9pt Helvetica Neue, Silver Slate

---

**Section Divider**
- Background: Black Pearl (`1c2331`)
- Eyebrow: Strategy color or Silver Slate, 10pt, uppercase, letter-spaced
- Section number + title: Chronicle, 36pt, Bold, White
- Accent bar: Thin 2–3pt horizontal rule in strategy color above/below title

---

**Content Slide — Light (Default)**
- Background: Warm White (`faf8f6`)
- Slide title: Chronicle, 26–28pt, Bold, Black Pearl (`1c2331`)
- Body text: Helvetica Neue, 13–14pt, Nevada (`666d74`)
- Cards/callout boxes: White (`ffffff`) fill, 1pt Timberwolf (`dbd8d3`) border,
  subtle rounded corners, optional left-border in strategy accent color
- Footer: Light version

---

**Content Slide — Dark**
- Background: Black Pearl (`1c2331`)
- Surface cards: Ebony Clay (`232b3a`) fill for panel backgrounds
- Card borders: Outer Space (`394150`)
- Slide title: Chronicle, 26–28pt, Bold, White
- Body text: Helvetica Neue, 13–14pt, Silver Slate (`b2bbc4`)
- Accents: Strategy mid color for highlights, stats, and decorative elements
- Footer: Dark version

---

**Stat / Metrics Slide ("The BIP Capital Difference" pattern)**
- Background: Black Pearl (`1c2331`)
- Eyebrow label: Silver Slate, uppercase
- Headline: Chronicle, 42–48pt, Bold, White (line 1) + Danube or strategy color (line 2)
- Body copy: Helvetica Neue, 13pt, Silver Slate, centered, max 3 lines
- Stat grid: 4 columns; large number (Chronicle, 42–48pt, White), label below
  (Helvetica Neue, 9pt, strategy color, uppercase, letter-spaced)
- Example pattern from website: "$2B+ / PLATFORM AUM", "35+ / ADVISOR PARTNERS"

---

**Comparison / "What You've Been Told vs. What Leading Firms Know" Slide**
- Background: Black Pearl (`1c2331`) for upper section, slightly lighter for table
- Table header row: Black Pearl with Silver Slate uppercase labels
- Table left column (myth): Helvetica Neue, 13pt, italic, Silver Slate — muted
- Table right column (truth): Helvetica Neue, 13pt, White — confident
- Row dividers: 1pt Outer Space (`394150`)
- Strategy accent can color the right-column header label

---

**Strategy Card Grid Slide (2×2 layout)**
- Background: Warm White (`faf8f6`)
- Section headline: Chronicle, 28–32pt, Bold, Black Pearl
- Subhead: Helvetica Neue, 13pt, Nevada
- Cards: White fill, Timberwolf border, 8–12px rounded corners
- Each card: Strategy eyebrow label in strategy color (uppercase), card title in
  Chronicle Bold Black Pearl, body in Nevada, CTA/link text in strategy color with →
- Card accent: Top border or left border in strategy mid color

---

**Problem / Challenge Slide (Three-column pull-quote pattern)**
- Background: Warm White (`faf8f6`)
- Headline + subhead: same as content slide
- Three columns with horizontal rule (Danube or strategy color) at top
- Pull quote: Chronicle Italic, 16–18pt, Black Pearl
- Supporting text: Helvetica Neue, 12pt, Nevada, preceded by → arrow
- No border on individual columns — separated by whitespace

---

**Team Slide**
- Background: Warm White (`faf8f6`) or White
- Photo cards: Rounded top corners, White background
- Name: Helvetica Neue Bold or Chronicle, 14–16pt, Black Pearl
- Title: Helvetica Neue, 12pt, Nevada
- Label badge: Strategy color or Mirage background, White text, small caps, 9pt
- Filter tags (ALL / INVESTMENT / MANAGEMENT / PLATFORM): Outlined pill buttons
  in Black Pearl; selected = Black Pearl fill, White text

---

**Closing Slide**
- Background: Black Pearl (`1c2331`)
- Headline: Chronicle, 40–44pt, Bold, White
- Sub-message: Helvetica Neue, 16pt, Silver Slate
- CTA: Mirage (`131a22`) filled button, White text, Helvetica Neue Bold, 13pt
- Logo: White version, centered or left-aligned

---

### 4.2 Recurring Visual Elements

**Atom/Orbital Illustration**
BIP Capital's brand icon is a multi-ring orbital/atom illustration. It appears on:
- Hero sections (large, right-aligned)
- Dark slides as a ghost/watermark (very low opacity, ~10–15%)
- Section pages as a decorative element

Render in SVG/illustration form. On dark slides: use White or Silver Slate strokes.
On light slides: use Timberwolf or Nevada strokes.

**Eyebrow Labels**
Small, uppercase, letter-spaced text above major headings. Always the strategy color
or Silver Slate. Helvetica Neue, 10–11pt, charSpacing ~2–2.5pt.
Examples: "INCOME STRATEGY", "THE BIP CAPITAL DIFFERENCE", "FOR ADVISORS", "VALUE FRAMEWORK"

**Horizontal Accent Rules**
- On dark slides: Silver Slate (`b2bbc4`) or strategy mid color, 0.5–1pt, full width
- On light slides: Timberwolf (`dbd8d3`), 0.5pt
- On strategy content: strategy mid color, 2–3pt, partial width (like the website's
  colored top-border on the three-column pull-quote cards)

**Comparison Table Styling**
- Header row: Black Pearl fill, White/Silver Slate text, uppercase
- Section sub-header rows: Ebony Clay fill, Silver Slate text, uppercase, bold
- Data rows: alternating White / very light tint (strategy light color)
- BIP Capital column: Light strategy tint background (e.g., Pattens Blue `d4e4f0`)
  to visually distinguish

**Numbered Process Steps (01, 02, 03, 04)**
- Number: Black Pearl box or strategy color box, White number inside, 14pt Helvetica Neue
- Title: Helvetica Neue Bold, 14pt, White (dark slide) or Black Pearl (light slide)
- Body: Helvetica Neue, 12pt, Silver Slate (dark) or Nevada (light)
- Card background: Ebony Clay (dark) or White with Timberwolf border (light)

**CTA Buttons**
- Primary: Mirage (`131a22`) fill, White text, Helvetica Neue Bold, 12–13pt
- Secondary/outlined: White fill, Black Pearl border (1–1.5pt), Black Pearl text
- Size: approximately 2.0–2.5" wide × 0.45" tall; subtle rounded corners

---

## 5. Logo Guidance

| Version | File | Use On |
|---|---|---|
| White wordmark | `assets/bip-logo-white.png` | All dark (Black Pearl, Mirage) backgrounds |
| Dark wordmark | `assets/bip-logo-dark.png` | All light (Warm White, White) backgrounds |

The BIP logo combines the **atom/orbital icon** + **"BIP CAPITAL"** wordmark in Helvetica
Neue or similar condensed sans-serif.

Placement: Top-left of every slide, ~1.5" wide × ~0.4" tall.

If logo files are unavailable, use text placeholder: **BIP ⬡ CAPITAL** in Helvetica
Neue Bold at appropriate size and color.

---

## 6. Footer

**Light slide footer:**
- Full-width rule: 0.5pt, Timberwolf (`dbd8d3`)
- Left: "BIP Capital | [Deck Title]" — Helvetica Neue, 9pt, Santa's Gray
- Right: "Private and Confidential – Not for Distribution | [Page #]" — same
- Position: y ≈ 5.25" (standard 7.5" height slide)

**Dark slide footer:**
- Full-width rule: 0.5pt, Outer Space (`394150`) or Silver Slate at 30% opacity
- Left: Deck title only — Helvetica Neue, 9pt, Silver Slate at 60% opacity
- Right: "Private and Confidential – Not for Distribution | [Page #]" — same

Footers appear on ALL slides unless explicitly excluded (title slide may omit left label).

---

## 7. Entity-Specific Overrides

### BIP Ventures
- Same core palette as BIP Capital. No color overrides.
- Logo: `assets/bip-ventures-logo.png` replaces BIP Capital logo.
- Context: Venture & Growth Equity strategy — use Persimmon family as lead accent.

### LAGO (Evergreen BDC / Private Credit vehicle)
- Lead accent: Danube (`74a1c5`) — aligned with Private Credit strategy.
- Secondary: Spanish Green (`7e9b7a`) for Evergreen-specific content.
- Logo: `assets/lago-logo.png` replaces BIP Capital logo.
- All typography, layout, and footer standards remain identical.

---

## 8. Voice & Content Guidelines

1. **Institutional, not promotional.** BIP Capital's voice is precise, confident, and
   grounded. Every claim is defensible. No hedge language. No hype words.

2. **Challenger framing.** The central tension is alpha vs. beta, quality vs. access,
   operating system vs. marketplace. Content should consistently position BIP on the
   side of quality and transparency.

3. **Graphic-forward.** Every slide deserves a visual element — stat grid, comparison
   table, card layout, icon, or data visualization. A slide that is just a title and a
   paragraph needs to be redesigned.

4. **Dual-perspective value.** BIP content always acknowledges both what clients receive
   AND what the advisory firm receives. Build this in wherever relevant.

5. **No AI-sounding language.** Avoid: leverage, synergy, holistic, paradigm, cutting-edge,
   robust, seamless, game-changing, unlock, empower. Write the way the BIP team talks.

6. **Footnotes are sacred.** Performance footnotes must appear word-for-word as provided.
   Never paraphrase, shorten, or summarize. Place at bottom of the relevant slide.

7. **Confidentiality.** "Private and Confidential – Not for Distribution" appears in the
   footer on every slide. Never omit.

---

## 9. Charts & Data Visualization

### 9.1 Chart Color Sequence (multi-series)

When multiple series are needed, draw from strategy families in this order:
1. Danube (`74a1c5`) — Primary series / Private Credit
2. Persimmon (`c45b4d`) — Series 2 / Venture
3. Gold (`ba9052`) — Series 3 / Acquisitions
4. Heather (`9485a6`) — Series 4 / Portfolio
5. Spanish Green (`7e9b7a`) — Series 5 / Evergreen
6. Persimmon Ink (`73342c`) — Negative / loss data

### 9.2 Chart Styling Rules

```javascript
const brandChartDefaults = {
  chartColors: ["74a1c5", "c45b4d", "ba9052", "9485a6", "7e9b7a", "73342c"],
  catAxisLabelColor: "8c9399",   // Santa's Gray
  valAxisLabelColor: "8c9399",
  valGridLine: { color: "dbd8d3", size: 0.5 },  // Timberwolf
  catGridLine: { style: "none" },
  dataLabelColor: "1c2331",      // Black Pearl
  showLegend: true,
  legendPos: "b",
  legendFontSize: 10,
  titleFontFace: "Helvetica Neue",
  titleFontSize: 14,
  titleColor: "1c2331",          // Black Pearl
};
```

---

## 10. PptxGenJS Brand Constants (2026)

```javascript
// ============================================================
// BRAND CONSTANTS — BIP CAPITAL 2026
// ============================================================
const BRAND = {

  // ── Darks (BIP Core) ──────────────────────────────────────
  darks: {
    mirage:      "131a22",  // Alt dark BG / CTA buttons
    blackPearl:  "1c2331",  // Primary dark BG (title, section, dark content)
    ebolayClay:  "232b3a",  // Surface dark BG (cards on dark slides)
    outerSpace:  "394150",  // Border on dark backgrounds
  },

  // ── Mids ──────────────────────────────────────────────────
  mids: {
    nevada:      "666d74",  // Body text on light
    santasGray:  "8c9399",  // Subtle/secondary text
    silverSlate: "b2bbc4",  // Text on dark (muted)
  },

  // ── Lights ────────────────────────────────────────────────
  lights: {
    timberwolf:  "dbd8d3",  // Border on light BG
    warmWhite:   "faf8f6",  // Light slide background
    white:       "ffffff",  // Card / surface fills
  },

  // ── Strategy Accent Families ──────────────────────────────
  strategies: {
    privateCredit: {
      light: "d4e4f0",   // Pattens Blue
      mid:   "74a1c5",   // Danube
      ink:   "3f6481",   // Danube Ink
    },
    ventureGrowth: {
      light: "f2d6d1",   // Soft Blush
      mid:   "c45b4d",   // Persimmon
      ink:   "73342c",   // Persimmon Ink
    },
    acquisitions: {
      light: "ede0cc",   // Parchment
      mid:   "ba9052",   // Gold
      ink:   "6d542f",   // Gold Ink
    },
    portfolio: {
      light: "e0d8e4",   // Soft Lilac
      mid:   "9485a6",   // Heather
      ink:   "4d4255",   // Heather Ink
    },
    aiStrategies: {
      light: "e0d8e4",   // Same as portfolio
      mid:   "9485a6",
      ink:   "4d4255",
    },
    evergreenBDC: {
      light: "d4e2d3",   // Approximated green tint
      mid:   "7e9b7a",   // Spanish Green
      ink:   "4a5e48",   // Approximated green ink
    },
  },

  // ── Text Colors ───────────────────────────────────────────
  text: {
    onLight:   "1c2331",  // Black Pearl — headings on light BG
    body:      "666d74",  // Nevada — body on light
    onDark:    "ffffff",  // White — headings on dark
    muted:     "b2bbc4",  // Silver Slate — secondary on dark
    subtle:    "8c9399",  // Santa's Gray — captions, subtle labels
  },

  // ── Fonts ─────────────────────────────────────────────────
  fonts: {
    display: "Chronicle Display",   // fallback: Georgia
    body:    "Helvetica Neue",       // fallback: Arial
  },

  // ── Type Sizes ────────────────────────────────────────────
  sizes: {
    titleSlide:    54,
    sectionHeader: 36,
    slideTitle:    28,
    eyebrow:       10,
    body:          13,
    bullet:        12,
    caption:        9,
    metricLarge:   44,
    metricMid:     28,
    metricLabel:   10,
    ctaButton:     12,
  },
};

// ── Quick-access aliases ──────────────────────────────────────
const BG_DARK    = BRAND.darks.blackPearl;
const BG_LIGHT   = BRAND.lights.warmWhite;
const BG_CARD_D  = BRAND.darks.ebolayClay;
const BG_CARD_L  = BRAND.lights.white;
const BORDER_D   = BRAND.darks.outerSpace;
const BORDER_L   = BRAND.lights.timberwolf;
const TEXT_HEAD  = BRAND.text.onLight;
const TEXT_BODY  = BRAND.text.body;
const TEXT_LIGHT = BRAND.text.onDark;
const TEXT_MUTED = BRAND.text.muted;


// ============================================================
// HELPER FUNCTIONS
// ============================================================

/**
 * Add an eyebrow label (small uppercase label above title)
 * @param {object} slide   - pptxgenjs slide
 * @param {string} text    - label text (will be uppercased)
 * @param {string} color   - hex color (default: Santa's Gray)
 * @param {number} x,y,w   - position
 */
function addEyebrow(slide, text, color = BRAND.mids.santasGray, x = 0.5, y = 0.4, w = 9.0) {
  slide.addText(text.toUpperCase(), {
    x, y, w, h: 0.28,
    fontSize:   BRAND.sizes.eyebrow,
    fontFace:   BRAND.fonts.body,
    color:      color,
    bold:       false,
    charSpacing: 2.2,
    margin: 0,
  });
}

/**
 * Add a branded slide title
 */
function addSlideTitle(slide, titleText, darkBg = false, y = 0.65) {
  slide.addText(titleText, {
    x: 0.5, y, w: 9.0, h: 0.7,
    fontSize: BRAND.sizes.slideTitle,
    fontFace: BRAND.fonts.display,
    color: darkBg ? TEXT_LIGHT : TEXT_HEAD,
    bold: true,
    margin: 0,
  });
}

/**
 * Add a metric callout (big number + uppercase label beneath)
 */
function addMetric(slide, number, label, x, y, w, darkBg = false, color = null) {
  const numColor = color || (darkBg ? BRAND.lights.white : BRAND.darks.blackPearl);
  slide.addText(number, {
    x, y, w, h: 0.8,
    fontSize: BRAND.sizes.metricLarge,
    fontFace: BRAND.fonts.display,
    color:    numColor,
    bold:     true,
    align:    "center",
    margin:   0,
  });
  slide.addText(label.toUpperCase(), {
    x, y: y + 0.78, w, h: 0.3,
    fontSize:    BRAND.sizes.metricLabel,
    fontFace:    BRAND.fonts.body,
    color:       darkBg ? BRAND.mids.silverSlate : BRAND.mids.santasGray,
    align:       "center",
    charSpacing: 1.8,
    margin:      0,
  });
}

/**
 * Add a strategy-colored top-border card
 */
function addStrategyCard(slide, strategy, title, body, x, y, w, h, darkBg = false) {
  const s = BRAND.strategies[strategy];
  // Card background
  slide.addShape(pres.shapes.ROUNDED_RECTANGLE, {
    x, y, w, h,
    fill: { color: darkBg ? BRAND.darks.ebolayClay : BRAND.lights.white },
    line: { color: darkBg ? BRAND.darks.outerSpace : BRAND.lights.timberwolf, width: 0.75 },
    rectRadius: 0.08,
  });
  // Strategy top accent bar
  slide.addShape(pres.shapes.RECTANGLE, {
    x, y, w, h: 0.05,
    fill: { color: s.mid },
    line: { style: "none" },
  });
  // Title
  slide.addText(title, {
    x: x + 0.2, y: y + 0.15, w: w - 0.4, h: 0.45,
    fontSize: 14,
    fontFace: BRAND.fonts.display,
    color:    darkBg ? TEXT_LIGHT : TEXT_HEAD,
    bold:     true,
    margin:   0,
  });
  // Body
  slide.addText(body, {
    x: x + 0.2, y: y + 0.58, w: w - 0.4, h: h - 0.7,
    fontSize: 11,
    fontFace: BRAND.fonts.body,
    color:    darkBg ? BRAND.mids.silverSlate : BRAND.text.body,
    margin:   0,
  });
}

/**
 * Add an accent horizontal rule
 */
function addRule(slide, x, y, w, darkBg = false, strategyColor = null) {
  const color = strategyColor || (darkBg ? BRAND.mids.silverSlate : BRAND.lights.timberwolf);
  slide.addShape(pres.shapes.LINE, {
    x, y, w, h: 0,
    line: { color, width: 0.75 },
  });
}

/**
 * Get fresh shadow (never reuse object — pptxgenjs mutates options)
 */
function makeShadow() {
  return { type: "outer", color: "000000", blur: 8, offset: 2, angle: 135, opacity: 0.08 };
}
```

---

## 11. QA Checklist — Brand-Specific

After running the base pptx skill's standard QA process, verify:

1. **Color accuracy:** Every hex code in the output belongs to the 2026 palette above.
   Search generated code for any retired colors (e.g., `f05D3C` orange, `ffc744` yellow,
   `7fadce` polo blue, `7b5d8e` rum).

2. **Strategy color discipline:** Strategy accent colors are only used for their designated
   strategy. No cross-contamination.

3. **Background accuracy:** Light slides use Warm White (`faf8f6`), not pure white.
   Dark slides use Black Pearl (`1c2331`), not pure black.

4. **Font compliance:** Chronicle Display (or Georgia) for all display/title text.
   Helvetica Neue for all body/label text. No Calibri.

5. **Footer present:** Every slide has a footer with confidentiality language.

6. **Eyebrow labels:** Uppercase, correct strategy or neutral color, appropriate
   letter-spacing. Never bold.

7. **Logo:** Correct version (white on dark, dark on light). If files unavailable,
   text placeholder is present.

8. **Footnotes intact:** Performance or compliance footnotes appear word-for-word.

9. **Tone:** Read all slide text for AI-sounding language. Rewrite anything that
   sounds generic.

---

## 12. Key Differences from Prior Brand Version

| Element | Old (Pre-2026) | New (2026) |
|---|---|---|
| Lead accent | Orange (`f05D3C`) | Strategy-specific families (Blue, Persimmon, Gold, Purple, Green) |
| Secondary accent | Yellow (`ffc744`) | Retired |
| Dark background | `1C252C` | Black Pearl `1c2331` (similar but updated) |
| Light background | White `FFFFFF` | Warm White `faf8f6` |
| Body text color | `000000` (black) | Nevada `666d74` |
| Mid blue | `7B99B0` | Silver Slate `b2bbc4` |
| Strategy color system | None (single accent) | Full strategy-to-color mapping |
| Chart colors | Teal-first | Strategy family colors |
| LAGO accent | Steel Blue `395871` | Danube `74a1c5` (Private Credit family) |

---

## 13. Reference: Website Design Patterns

The following patterns from the 2026 BIP Capital website are the design source of
truth for all materials:

- **Hero section:** Large serif headline (dark + Danube/strategy colored second line),
  italic serif subhead, atom illustration right-aligned.
- **Dark stat section:** Black Pearl BG, Chronicle headlines, Silver Slate body,
  strategy-colored stat numbers.
- **Two-column comparison table:** Dark header rows, alternating light rows, BIP
  column highlighted in strategy light tint.
- **2×2 strategy card grid:** Warm White BG, White cards, strategy eyebrow color,
  Chronicle card titles, Nevada body text, strategy-colored CTA links.
- **Three-column pull quote:** Warm White BG, horizontal rule in strategy color at top
  of each column, Chronicle Italic pull quote, Nevada body with → arrow.
- **Numbered process cards:** Dark BG, numbered boxes in strategy color, Helvetica
  Neue Bold titles, Silver Slate descriptions.
- **Team grid:** Photo cards, Chronicle name, Nevada title, strategy badge pill.
