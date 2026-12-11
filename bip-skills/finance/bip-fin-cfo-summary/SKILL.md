---
name: bip-fin-cfo-summary
version: 2026.12
description: >
  Template and rules for the BIP Capital CFO's quarterly portfolio summary
  (the `cfo-summary` document): headline fund performance, portfolio company
  financial highlights, valuation mark changes, watchlist, decisions needed,
  and open questions. Use for "CFO summary," "quarterly portfolio summary,"
  "portfolio update for the board," or the final step of the quarterly review.
  Load bip-fin-ground-rules first.
---

# BIP Capital: CFO Portfolio Summary

The `cfo-summary` is the board's one document for the quarter. It summarizes
the team's signed-off work. It adds no new analysis and no figure that is not
in a signed-off deliverable.

Read `bip-fin-ground-rules` first. Write the summary only after every
`company-review`, `fund-performance`, `valuation-marks`, and `watchlist`
document for the quarter has passed the sign-off checks in
`bip-fin-portfolio-review-cycle`.

## Rules

- Lead with what changed and what needs a decision. The board has the detail
  documents; link them.
- Every figure links to the deliverable it came from.
- If marks are not yet approved, label NAV-based figures `Proposed marks`.
- Keep it to about two pages. Put long tables in an attached .xlsx.

## Template

```markdown
# Portfolio Review — <YYYY-Qn>
Confidential — Internal Only. Prepared by the CFO agent on <date>.
Marks status: <Approved on <date> | Proposed — awaiting approval>

## 1. Headlines
- 3–6 bullets: the most important changes this quarter, each with a figure
  and a link.

## 2. Decisions needed
| # | Decision | Recommended | Owner | Due |
|---|---|---|---|---|

## 3. Fund performance (as of <date>)
| Fund | Vintage | Paid-in | Distributions | NAV | Net IRR | TVPI | DPI | Δ TVPI QoQ |
|---|---|---|---|---|---|---|---|---|
Source: `fund-performance` documents.

## 4. Portfolio companies
| Company | Fund | Stage | ARR / Revenue | Growth YoY | Burn multiple | Runway (mo) | Last round | vs. budget | Watchlist |
|---|---|---|---|---|---|---|---|---|---|
Source: `company-review` documents. Mark rows with stale data.

## 5. Valuation
| Company | Prior mark | Proposed mark | Δ % | Method | Driver |
|---|---|---|---|---|---|
Total fund NAV change bridge: prior NAV → contributions → distributions →
unrealized change → realized gains → current NAV.
Source: `valuation-marks` documents.

## 6. Watchlist
| Company | Tier | Trigger | Recommended action |
|---|---|---|---|
Source: `watchlist` document.

## 7. Data quality
Companies with stale or missing Chronograph data, and what is being done.

## 8. Open questions

## Sources
Deliverables and data packs used, with Chronograph session IDs.
```
