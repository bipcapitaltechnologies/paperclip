---
name: bip-fin-watchlist
version: 2026.12
description: >
  Early-warning monitoring for BIP Capital portfolio companies for the
  `watchlist` document: liquidity, covenant, performance, reporting,
  governance, and valuation triggers; Green/Amber/Red tiers; ranking;
  escalation to the CFO; and tracking how companies move between tiers
  quarter to quarter. Use for "watchlist," "early warning," "at-risk
  companies," "which companies are in trouble," "runway risk," or
  "covenant risk." Load bip-fin-ground-rules first.
---

# BIP Capital: Portfolio Watchlist

The watchlist answers one question for the CFO: which companies need
attention now, and why?

Read `bip-fin-ground-rules` and the finance profile first. Work from the
signed-off `company-review` documents for the quarter and the prior quarter's
`watchlist`. Do not request new Chronograph data unless a trigger cannot be
tested without it.

## Triggers

Test every company in scope against each trigger. A trigger that cannot be
tested because data is missing is recorded as **Untested**, not as passed.

| Area | Red | Amber |
| --- | --- | --- |
| Runway | < 6 months, no committed financing | 6–12 months, or inside the raise window (cash-out within 9 months) with no round in process |
| Financing | Round failed, or bridge/insider-only round to extend runway | 24+ months since last priced round and runway < 18 months |
| Venture debt covenants | Breach, waiver requested, or lender MAC notice | Headroom < 10%, breach projected within 2 quarters, or amortization starts within 2 quarters while runway < 12 months |
| ARR / revenue vs. budget | > 30% below, quarter or YTD | 20–30% below, or 2+ consecutive quarters of material misses |
| Burn vs. budget | > 40% above | 20–40% above |
| Growth | ARR or revenue down YoY | Growth below half of budgeted growth |
| Efficiency | Burn multiple > 3.0x, or net new ARR ≤ 0 while burning cash | Burn multiple 2.0–3.0x |
| Retention | NRR < 90% or GRR < 80% | NRR 90–100% |
| Gross margin | Down > 10 pp YoY | Down 5–10 pp YoY |
| Milestones (pre-revenue) | Core milestone missed with runway < 12 months | Milestone slipped one or more quarters |
| Reporting | No data in Chronograph for 2+ quarters | Data stale per the finance profile |
| Valuation | Proposed mark down > 30% QoQ | Proposed mark down 10–30% QoQ |
| Events in the data pack | Founder/CEO departure, litigation, going-concern note | Other C-suite departure, down round |

The finance profile can override thresholds.

## Tiers

- **Red:** any Red trigger. Escalate to the CFO in the same heartbeat with a
  comment on the review issue; do not wait for the watchlist to be finished.
- **Amber:** two or more Amber triggers, or one Amber trigger for two
  consecutive quarters.
- **Green:** everything else.
- **Unrated:** more than half the triggers are Untested.

## Ranking

Within each tier, rank by exposure: BIP's current fair value plus unfunded
reserves for the company, largest first.

## Rules

- State facts and triggers. No recommendation to sell, write off, or
  invest more; the CFO decides on action.
- "Recommended action" is limited to monitoring and information steps, e.g.
  "request the 13-week cash forecast," "ask for covenant compliance
  certificate," "move to monthly review."
- Note every tier change from the prior quarter and why.

## Template

```markdown
# Watchlist: <YYYY-Qn>
Confidential — Internal Only. Based on company reviews as of <date>.

## Summary
Counts by tier, changes from last quarter, total exposure in Red and Amber.

## Red
| Rank | Company | Fund | Exposure | Triggers (with figures) | Since | Recommended action |
|---|---|---|---|---|---|---|

## Amber
(same columns)

## Unrated
| Company | Untested triggers | Missing data |
|---|---|---|

## Tier changes since <prior quarter>
| Company | From | To | Reason |
|---|---|---|---|

## Trigger matrix
One row per company, one column per trigger: R / A / G / Untested.

## Open questions
## Sources
```
