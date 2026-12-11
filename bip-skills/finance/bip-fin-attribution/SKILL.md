---
name: bip-fin-attribution
version: 2026.12
description: >
  Performance attribution for BIP Capital funds: how much each portfolio
  company contributes to fund value and value change, concentration of value,
  realized vs. unrealized split, gross MOIC and IRR per investment, and a
  value-creation bridge (revenue growth, multiple change, net debt) for
  companies with the data. Use for "attribution," "what drove the fund,"
  "contribution by company," "value creation," "concentration," or the
  contribution section of the fund-performance document. Load
  bip-fin-ground-rules first.
---

# BIP Capital: Fund Attribution

Read `bip-fin-ground-rules` first. Results go in the **Contribution by
company** section of the `fund-performance` document. Use the investment-level
cost, proceeds, and fair values from the data pack.

## Contribution table

| Company | Invested cost | Realized | Fair value | Total value | Gross MOIC | Gross IRR | Value gain | % of fund gain | Δ FV this quarter | % of quarter's change |
|---|---|---|---|---|---|---|---|---|---|---|

- **Total value** = Realized + Fair value
- **Value gain** = Total value − Invested cost
- **% of fund gain** = Company value gain ÷ Sum of all value gains (losses
  included, so the column adds to 100%)
- **Δ FV this quarter** = Fair value_t − Fair value_t−1 − New investment in
  the quarter + Proceeds received in the quarter

Sort by total value, largest first. Add a totals row and check it against
the fund's gross figures.

## Concentration

Venture returns follow a power law: a few companies usually drive most of the
value. Report:

- Share of NAV and of total value gain in the top 1, top 3, and top 5
  companies
- Number of companies that make up 50% of NAV
- MOIC distribution: count of companies at < 1.0x, 1.0–3.0x, 3.0–10x,
  and > 10x
- Fund TVPI excluding the top company (how much the fund depends on it)
- Share of NAV by sector, stage, and investment year, if the data has them

## Value-creation bridge

For companies where the valuation uses a multiple and the data pack has entry
and current ARR or revenue, the multiple, and net debt (use ARR or revenue
for venture companies; EBITDA only for profitable companies):

```
Equity value change =
    Revenue growth effect     (Rev_now − Rev_entry) × Multiple_entry
  + Multiple change effect    (Multiple_now − Multiple_entry) × Rev_now
  + Net debt change           −(NetDebt_now − NetDebt_entry)
  + Other / dilution          balancing item, explained
```

Then apply BIP's ownership %, and show dilution from new rounds and the
effect of liquidation preferences in the balancing item. Show the bridge only for companies with every
input sourced; list the others as "Bridge not available — <missing input>."

## Commentary

Three to six sentences: which companies drove the fund's gain and the
quarter's change, how concentrated value is, and how much of TVPI is realized
(DPI) vs. unrealized (RVPI).
