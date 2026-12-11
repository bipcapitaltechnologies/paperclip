---
name: bip-fin-valuation-marks
version: 2026.12
description: >
  Quarterly fair-value marks for BIP Capital portfolio investments under ASC
  820 and the IPEV guidelines, for the `valuation-marks` document: choosing
  the method (calibrated last round, market comparables, income approach),
  calibration and roll-forward, allocating enterprise value across the
  capital structure, checks against Chronograph's recorded value, the mark
  change explanation, and the valuation package for approval. Includes the
  draft valuation policy. Use for "marks," "fair value," "valuation
  committee," "write-down," "write-up," "NAV marks," or "ASC 820." Load
  bip-fin-ground-rules first.
---

# BIP Capital: Quarterly Valuation Marks

Read `bip-fin-ground-rules`, the finance profile, and
[`references/valuation-policy.md`](references/valuation-policy.md) first.
The policy wins over this skill where they differ. Until the principal
adopts the policy, label every mark `Proposed — policy not adopted`.

Marks are **proposals** until the board approves them (see
`bip-fin-portfolio-review-cycle`). Never write a mark into Chronograph or any
other system.

## Inputs

For each company, use:

- The signed-off `company-review` for the quarter
- The investment and ownership data pack (securities, cost, ownership,
  last round, prior mark)
- Comparable company or transaction multiples from a cited source. If no
  licensed or public source is available, say so; do not invent multiples.

## 1. Choose the method

BIP Capital holds minority positions in preferred stock of venture-backed
technology companies. Most marks start from the last priced round and move
with the company's progress and with public software multiples.

| Situation | Primary method | Cross-check |
| --- | --- | --- |
| Priced round with a third-party lead in the last 12 months, no material change since | Calibrated last round, rolled forward | EV/ARR (or EV/Revenue) comparables |
| Pre-revenue, no recent round | Last round adjusted for milestones achieved or missed against the plan the round was priced on | Scenario analysis (PWERM) |
| ARR-generating, no recent round | EV/ARR or EV/NTM revenue from public software comparables, calibrated to the last round | Last round rolled forward |
| Late stage or profitable | EV/NTM revenue or EV/EBITDA comparables | Income approach (DCF) |
| Signed sale, term sheet, or secondary at a known price | Transaction price, adjusted for probability, timing, and security differences | — |
| Down round, bridge, or insider-only round | New price, tested for whether the round was arm's length | Market approach |
| Distress, runway < 6 months with no financing | Recovery analysis using the liquidation preferences | Market approach |

"Cost" or "last round price" is a starting point that needs calibration, not
a method on its own after the first 12 months. A round led only by existing
investors, or with unusual terms (heavy preference, ratchets, warrants), is
weaker evidence of fair value; say so and adjust.

## 2. Calibrate and roll forward

1. At the last arm's-length round, back-solve the equity value implied by
   the round price across the whole capital structure (using the same
   allocation method as step 3 below, not post-money × ownership alone), then
   the enterprise value and the implied multiple (EV ÷ ARR or revenue at
   that date).
2. Each quarter, move that implied multiple by the change in the comparable
   public software multiples since the round, adjusted for how the company
   has performed against the plan the round was priced on (growth, burn,
   milestones).
3. Apply the rolled-forward multiple to the company's current ARR or revenue
   (TTM or NTM; be consistent with the comparables).
4. Enterprise value − net debt (venture debt − cash) = equity value.

For pre-revenue companies, skip the multiple: adjust the last round equity
value for milestones achieved or missed, and say which milestones.

Document each adjustment and its reason. A discount or premium without a
reason is not allowed.

## 3. Allocate equity value

Venture companies almost always have several series of preferred stock with
different liquidation preferences, so fully diluted ownership × equity value
is usually wrong. Allocate to BIP's specific series:

- **Equity value well above total preferences** (all series would convert):
  fully diluted ownership % × equity value is acceptable; say so.
- **Otherwise:** use an option-pricing method (OPM), probability-weighted
  scenarios (PWERM), or a hybrid, as the policy specifies. Model each series'
  preference amount, multiple, participation, seniority, and conversion.
- Use the preference terms, share counts, and option pool from the data
  pack. If terms are missing, stop and add an Open Question; do not assume
  them.

## 4. Checks

For each company, flag in the document:

- Mark change vs. prior quarter beyond the finance profile threshold
- Proposed mark differs from Chronograph's recorded value for the quarter
- Implied multiple outside the comparable range
- Company review shows a watchlist trigger, but the mark is flat or up
- Mark above the last round price while the company missed plan, or below it
  while the company beat plan, without a written reason

## 5. Mark change explanation

For every company over the threshold, write a bridge:

| Driver | Δ fair value | Note |
|---|---|---|
| Company performance (ARR/revenue change, milestones) | | |
| Market multiple change | | |
| Net debt / cash change | | |
| New round or transaction | | |
| Capital structure / preference effect | | |
| Other (explain) | | |
| **Total change** | | |

## Template

```markdown
# Valuation marks: <Fund> (<YYYY-Qn>)
Confidential — Internal Only. Valuation date: <quarter end>.
Status: <Proposed — policy not adopted | Proposed | Approved <date>>

## Summary
Total fair value prior → proposed, number of marks up, down, flat.

## Marks
| Company | Security | Cost | Prior FV | Proposed FV | Δ % | Method | Key input | Chronograph FV | Flag |
|---|---|---|---|---|---|---|---|---|---|

## Company detail
One subsection per company over the threshold or flagged: method, inputs,
calibration, allocation, explanation bridge.

## Comparables used
Source, date, and multiples for each comparable set.

## Open questions
## Sources
```

Attach the .xlsx valuation model with one tab per company and a summary tab.
