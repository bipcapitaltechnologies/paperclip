# BIP Capital — Brand Reference

A format-agnostic guide to BIP Capital's visual identity and voice. Apply these standards to any deliverable: charts, slide decks, spreadsheets, web pages, PDFs, articles, dashboards, or print materials.

---

## Color Palette

### Primary Colors

| Color | Hex | Role |
|---|---|---|
| Dark Blue-Grey | `#1C252C` | Primary dark background. Title pages, section dividers, closing pages, intentionally dark content surfaces. The dominant BIP backdrop. |
| Orange | `#F05D3C` | Lead brand accent. Headers, key shapes, eyebrow labels, CTA elements, stat highlights. The BIP signature color. |
| Yellow | `#FFC744` | Secondary accent. Offsets the orange; callout highlights, metric emphasis, warm contrast. |
| Grey | `#C1C4C7` | Neutral. Borders, muted backgrounds, table headers, dividers on light surfaces. |

### Light / Tint Variants

| Color | Hex | Role |
|---|---|---|
| Mid Blue-Grey | `#7B99B0` | Lighter contrast of primary background. Muted/secondary text on dark surfaces; subtle labels. |
| Orange (light) | `#FFBFB0` | Light fill for content cards or callout boxes when full orange is too heavy. |
| Yellow (light) | `#F9E4B4` | Warm tint for metric callouts and highlight backgrounds. |
| Grey (light) | `#E9F0F7` | Cool tint for body backgrounds, secondary panels, alternating table rows. |

### Chart-Only / Data Visualization Colors

These colors should **only** appear in charts, graphs, and data visualizations. Never use them for backgrounds, shapes, or text styling outside of data viz.

| Color | Hex | Role |
|---|---|---|
| Teal | `#3D7C6D` | Series 1 |
| Teal (light) | `#B8D9D1` | Series 1 light variant / area fill |
| Steel Blue | `#395871` | Series 2 |
| Sky Blue | `#7FADCE` | Series 3 |
| Deep Red | `#BE1F0A` | Negative / alert / loss values |
| Warm Grey | `#7E858A` | Series 5 / muted / benchmark line |

**Chart color sequence (apply in this order):**

1. Teal (`#3D7C6D`)
2. Steel Blue (`#395871`)
3. Sky Blue (`#7FADCE`)
4. Teal light (`#B8D9D1`)
5. Warm Grey (`#7E858A`) — benchmarks
6. Deep Red (`#BE1F0A`) — negatives only

### Text Colors

| Context | Hex |
|---|---|
| Light text (on dark backgrounds) | `#F7F9F4` |
| Dark text (on light/white backgrounds) | `#000000` |
| Muted text on light | `#888888` |
| Muted text on dark | `#7B99B0` |

---

## Color Application Rules

1. **Lead with orange (`#F05D3C`)** as the dominant accent. It should be the first color a viewer notices — eyebrow labels, key shapes, stat values, accent bars.
2. **Dark Blue-Grey (`#1C252C`)** backgrounds are reserved for title surfaces, section dividers, closing surfaces, and intentionally dark content surfaces. Default content surfaces are white or light tints.
3. **Never use chart-only colors** for backgrounds, shapes, or text styling. They exist exclusively for data visualization.
4. **Contrast rule:** Text on dark backgrounds always uses `#F7F9F4`. Text on light backgrounds always uses `#000000`. No exceptions.
5. **Yellow is always secondary to orange.** Never lead with yellow alone. Use it to add warmth and contrast alongside orange.
6. **Mid Blue-Grey (`#7B99B0`)** is for muted labels and secondary text on dark surfaces — never as a primary text color on light backgrounds.

---

## Typography

### Font Pairing

| Element | Font | Fallback |
|---|---|---|
| Headers / Titles / Display | Chronicle Disp Comp | Georgia, serif |
| Body / Labels / Data | Helvetica Neue | Helvetica Neue, sans-serif |
| Captions / Footnotes | Helvetica Neue | Helvetica Neue, sans-serif |

### Size Reference

Approximate sizes — scale proportionally to the medium (presentation, document, web, etc.).

| Element | Size | Weight | Notes |
|---|---|---|---|
| Display headline | 54pt | Bold | Chronicle |
| Section header | 32pt | Bold | Chronicle |
| Page/slide title | 24–28pt | Bold | Chronicle or Helvetica Neue |
| Eyebrow label | 11pt | Regular | Helvetica Neue, uppercase, ~0.12em letter-spacing, orange |
| Body text | 13–14pt | Regular | Helvetica Neue |
| Captions / footnotes | 9pt | Regular/Italic | Helvetica Neue |
| Metric callout (number) | 36pt | Bold | Orange or yellow |
| Metric label | 11pt | Regular | Helvetica Neue, uppercase, muted |

### Typography Rules

1. **Never use fonts outside the approved pairing.** No Calibri, no Times New Roman, no system defaults. If Chronicle Disp Comp is unavailable, use Georgia — never substitute another sans-serif.
2. **Left-align body text.** Center-align only on title surfaces, section dividers, closing surfaces, and single-line metric callouts.
3. **Eyebrow labels** are always Helvetica Neue, uppercase, ~11pt, orange (`#F05D3C`), with generous letter-spacing (~0.10–0.12em).
4. **Footnotes** are 9pt Helvetica Neue italic, full width, muted color (`#7B99B0` on dark, `#888888` on light).
5. **Stat/metric numbers** can use Chronicle for visual weight on dark backgrounds, or Helvetica Neue Bold on light. Number is always orange or yellow; label beneath is muted grey.

---

## Recurring Visual Elements

### Logo

- **White logo** (`bip-logo-white`) — use on dark (`#1C252C`) backgrounds.
- **Dark logo** (`bip-logo-dark`) — use on light/white backgrounds.
- The mark consists of the atom/orbital icon + "BIP CAPITAL" wordmark.
- If logo files aren't available, use the text placeholder "BIP ⬡ CAPITAL" in Helvetica Neue Bold.

### Eyebrow Labels

Small uppercase text in orange placed above headlines (e.g., "ABOUT BIP CAPITAL", "WHAT WE KNOW ABOUT"). Helvetica Neue, ~11pt, `#F05D3C`, letter-spacing 0.10–0.12em.

### Accent Bars

Thin 4px left-border in orange (`#F05D3C`) on content cards, callout boxes, and section labels. Pair with a light fill background (`#FFBFB0` or `#F9E4B4`).

### Horizontal Dividers

Thin lines (0.5–1pt) in `#C1C4C7` on light surfaces or `#7B99B0` on dark. Use to separate sections within a layout.

### Stat / Metric Boxes

Rounded rectangle cards on dark (`#1C252C`) backgrounds. Value text in white (Chronicle or Helvetica Neue Bold). Label in `#7B99B0` uppercase. Used in groups of 4–8.

### Footers

**On light backgrounds:**
- Full-width 1px rule in `#C1C4C7` at top of footer zone
- Left: small BIP logo + title — Helvetica Neue, 10pt, `#888888`
- Right: "Private and Confidential – Not for Distribution" + page number — same styling

**On dark backgrounds:**
- Full-width 1px rule at 15% white opacity
- Left: title text only (no logo) — Helvetica Neue, 10pt, `#F7F9F4` at 70% opacity
- Right: confidentiality notice + page number — same styling

Footers appear on all pages/slides unless explicitly excluded.

---

## Charts & Data Visualization Standards

- **Series colors:** Apply the chart-only palette in the documented order.
- **Axis labels:** `#888888`, Helvetica Neue, ~10pt.
- **Gridlines:** Value-axis only, light grey (`#E0E0E0`), 0.5pt. No category-axis gridlines.
- **Data labels:** Black (`#000000`) on light backgrounds.
- **Legend:** Bottom placement, Helvetica Neue 10pt.
- **Title:** Helvetica Neue 14pt, `#1C252C`.
- **Negatives/losses:** Use Deep Red (`#BE1F0A`) — and only for that purpose.

---

## Entity-Specific Overrides

### BIP Ventures (Private Equity / High Growth Solutions)
- Same core palette as BIP Capital. Accent emphasis shifts slightly toward orange-red tones.
- Replace BIP Capital logo with BIP Ventures logo.
- No color overrides.

### LAGO (Private Credit / Evergreen BDC)
- **Override:** Primary accent becomes Steel Blue (`#395871`); secondary accent becomes Sky Blue (`#7FADCE`). Orange is replaced.
- Replace BIP Capital logo with LAGO wordmark.
- Typography, layout, and footer format remain identical to BIP Capital.

---

## Content & Tone Guidelines

1. **Confident, not arrogant.** BIP Capital's voice is institutional and precise. Avoid hedge language ("might," "could potentially") but also avoid hype ("revolutionary," "game-changing").
2. **Avoid AI-sounding language.** No "leverage," "synergy," "holistic," "paradigm," or "cutting-edge" unless they appear in the source content. Write the way the BIP team actually talks.
3. **Graphic-forward, not text-heavy.** Every content surface should have a visual element — shape, chart, icon, illustrated layout, or stat grid. If a page is just a title and a paragraph, redesign it.
4. **Challenger framing.** BIP's messaging is built on the alpha vs. beta distinction. Content should consistently position BIP as the quality alternative to platforms that optimize for access over returns.
5. **Confidentiality.** All deliverables include "Private and Confidential – Not for Distribution" in the footer unless explicitly intended for public distribution.
6. **Footnotes preserved exactly.** Performance footnotes (especially top-quartile DPI disclaimers) appear word-for-word as provided. Never paraphrase or shorten.

---

## QA Checklist

Before shipping any branded deliverable, verify:

1. **Color accuracy** — No hex codes outside the approved palette appear anywhere. Spot-check by searching the file for stray color values.
2. **Font compliance** — Every text element uses Chronicle Disp Comp or Helvetica Neue. No Calibri, Times New Roman, or system defaults.
3. **Logo presence** — Correct logo version (white on dark, dark on light) appears where required. If logo assets are unavailable, flag explicitly rather than omitting silently.
4. **Footer consistency** — Footer text and divider line appear on all required pages. Light footer on light surfaces, dark footer on dark. "Private and Confidential – Not for Distribution" is never missing (when applicable).
5. **Entity accuracy** — If the deliverable is for BIP Ventures or LAGO, confirm the correct override colors and logo are used throughout.
6. **Footnotes intact** — Performance footnote text matches the approved language exactly.
7. **Tone check** — Read all copy. Flag anything that sounds like generic AI writing rather than BIP Capital's institutional voice.
