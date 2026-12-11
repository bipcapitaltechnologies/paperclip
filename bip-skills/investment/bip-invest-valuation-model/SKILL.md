---
name: bip-invest-valuation-model
version: 2026.12
description: >
  Builds the BIP Capital valuation for an RIA acquisition or minority-stake
  target: EBITDA and EBOC multiples, revenue multiples as a sanity check, a
  DCF, comparable transactions from public press releases, acquirer 8-Ks and
  10-Ks, and any licensed reports, sensitivity tables, and deal structure
  (cash at close, earnout tied to revenue retention, equity rollover). Produces
  an Excel model with a fixed tab layout using the xlsx skill and the
  valuation document on the deal issue. Use for "value this firm,"
  "valuation," "what's it worth," "comps," "multiples," "DCF," "deal
  structure," "earnout," or "rollover." Load bip-invest-thesis-criteria first.
---

# BIP Capital: Valuation Model

The question this skill answers: what range of value is supportable, and how
should the price be structured to protect BIP Capital?

Read `bip-invest-thesis-criteria` and the thesis profile first. Earnings
inputs come from `bip-invest-ebitda-normalization`; revenue and retention
inputs come from `bip-invest-revenue-quality` and `bip-invest-client-analysis`.
Do not re-derive them here; link to them.

## Confidentiality

The valuation is BIP Capital's negotiating position. It stays on the deal
issue and goes to the CIO and the board only. Never share it, or any number
from it, with the target, a banker, or anyone outside the team. Never put it
in content for Marketing unless the CIO explicitly marks the figures cleared
for an internal IC deck.

## Preliminary vs Full DD

- **Preliminary DD:** inputs are estimates from public data. Present a wide
  range and label the whole valuation **Preliminary — based on estimates**.
  It answers "is this worth pursuing at a price we'd pay?", not "what do we
  offer?".
- **Full DD:** rebuild with actuals from the data room and narrow the range.

If the thesis profile's check size is `TODO`, stop and ask the CIO before
building the model.

## Methods

Use all three. Weight them in the summary and explain the weights.

1. **Multiple of adjusted EBITDA** (primary). Apply the comp range to TTM and
   forward adjusted EBITDA.
2. **Multiple of EBOC.** Common in smaller RIA deals; useful when owners stay
   on and replacement comp is uncertain. Make sure comps used the same basis.
3. **DCF.** Five-year projection from the revenue and earnings work:
   - Revenue = beginning AUM × (1 + organic growth + market return) × effective
     fee rate, minus fee compression
   - Margin from adjusted EBITDA, with integration cost changes
   - Discount rate: state the build-up. Default range 14%–20% for a private
     RIA; cite the basis.
   - Terminal value by exit multiple, cross-checked against perpetuity growth
4. **Revenue multiple** (sanity check only). Flag if the EBITDA-based value
   implies a revenue multiple far outside the comp range.

## Comparable transactions

Build the comp set from sources you can cite:

- Acquirer press releases announcing RIA acquisitions
- Public acquirers' 8-Ks (Item 1.01 and 2.01), 10-K and 10-Q acquisition
  notes, and merger proxy disclosures (search through
  `bip-invest-edgar-search`, or ask the Regulatory Analyst)
- Licensed industry M&A reports, **only** if listed under "Paid data sources
  licensed" in the thesis profile
- Form ADV changes showing the close (new control persons in Schedule A)

For each comp record: target, acquirer, announce and close dates, target AUM,
disclosed price or multiple, structure if disclosed, and source. Most RIA
deals do not disclose price. Never invent or infer an undisclosed price. Use
the comps that disclose terms, and describe the rest qualitatively (who is
buying, how often, at what size).

Adjust for size, growth, margin, client mix, and date. Explain each
adjustment in one line.

## Sensitivity tables

At minimum:

- Value vs. multiple (rows) × adjusted EBITDA (columns)
- DCF value vs. discount rate × terminal multiple
- Value vs. organic growth × market return
- Earnout payout vs. revenue retention at the measurement date

## Deal structure

Propose a structure that ties price to what transfers:

| Component | Purpose | Default range |
| --- | --- | --- |
| Cash at close | Pays for the business that transfers on day one | 50%–70% of total consideration |
| Earnout | Pays for revenue that stays | 15%–30%, measured 2–3 years after close |
| Equity rollover | Aligns sellers with the platform | 10%–30% |

- **Earnout metric:** revenue retention or revenue growth against a baseline
  (TTM revenue at close, adjusted for market movement if agreed). Show payout
  at 80%, 90%, 100%, and 110% of the baseline.
- **Key-person conditions:** link earnout and rollover vesting to the people
  identified in `bip-invest-key-person-risk`.
- **Minority stakes:** state the stake size, governance rights, and
  preference terms assumed; value the stake with a discount for lack of
  control only if the governance terms justify it.
- Structure ranges are defaults. The thesis profile's preferred structure
  overrides them.

## Excel model

Build the model with the `xlsx` skill. Use this tab layout:

| Tab | Contents |
| --- | --- |
| `Summary` | Valuation range by method, weights, football-field chart, recommended structure |
| `Inputs` | Every assumption in one place, each with source and Estimate/Actual flag |
| `Historical` | Revenue, normalized earnings, AUM roll-forward (from financial-dd) |
| `Projections` | Five-year revenue and earnings build |
| `DCF` | Discounting, terminal value, cross-check |
| `Comps` | Comparable transactions with sources and adjustments |
| `Multiples` | EBITDA, EBOC, and revenue multiple valuations |
| `Sensitivity` | The tables above |
| `Structure` | Cash, earnout, rollover; earnout payout grid |

Rules for the workbook:

- Inputs are entered only on `Inputs`; every other tab uses formulas.
- Label the header of every tab "CONFIDENTIAL — INTERNAL ONLY".
- Mark estimate cells visibly (for example, a fill color and a legend on
  `Inputs`).
- Name the file `<Firm short name>-valuation-<YYYY-MM-DD>.xlsx`.

## Output

1. Attach the .xlsx to the deal issue.
2. Write the `valuation` document on the deal issue: the range and recommended
   point, method weights, the comp set summary, key sensitivities, the
   proposed structure, the main assumptions that move value, and open
   questions. Link the attachment.
3. Tell the CIO in the deal issue that the valuation is ready.
