---
name: bip-fin-fund-returns
version: 2026.12
description: >
  Fund-level performance analysis for BIP Capital funds for the
  `fund-performance` document: paid-in capital, distributions, NAV, net and
  gross IRR, TVPI, DPI, RVPI, MOIC, public market equivalent (KS-PME),
  commitment pacing and unfunded commitments, the NAV roll-forward, and
  reconciliation with Chronograph's reported metrics. Includes formulas and
  the template. Use for "fund performance," "IRR," "TVPI," "DPI," "capital
  calls," "distributions," "NAV bridge," "unfunded," or "PME." Load
  bip-fin-ground-rules first.
---

# BIP Capital: Fund Returns

Read `bip-fin-ground-rules` and the finance profile first. Request the fund
cash flows and the company-level cost and fair values in one data request
(see the **Fund cash flows** and **Investment and ownership** templates in
`bip-fin-data-pack`).

Compute the metrics yourself from the dated cash flows **and** report
Chronograph's own figures. The two should agree; if they do not, the
difference is a finding.

## Definitions

Net figures are from the LP perspective (after fees, expenses, and carried
interest). Gross figures are investment-level (before fees and carry). Always
say which one a figure is.

| Metric | Formula |
| --- | --- |
| Paid-in capital (PIC) | Sum of capital contributions to date |
| Distributions | Sum of distributions to date (cash and stock at distribution value) |
| NAV | Fund net asset value at the as-of date |
| DPI | Distributions ÷ PIC |
| RVPI | NAV ÷ PIC |
| TVPI | (Distributions + NAV) ÷ PIC = DPI + RVPI |
| Gross MOIC (per investment) | (Realized proceeds + Fair value) ÷ Invested cost |
| Unfunded commitment | Commitment − PIC + recallable distributions |
| Net IRR | XIRR over dated LP cash flows: contributions negative, distributions positive, NAV as a positive final flow at the as-of date |
| Gross IRR | XIRR over dated investment cash flows: investments negative, proceeds positive, fair value as a final flow |

### IRR rules

- Use actual cash flow dates, not quarter-end bucketing, unless only
  quarterly data is available; then say so.
- State whether a subscription credit line is used. If Chronograph gives
  both levered and unlevered IRR, report both.
- Venture funds follow a J-curve: fees and early write-downs push early
  returns down before the winners mature. If the fund is less than three
  years past its first close, add the note "IRR not meaningful in early
  years" next to the figure and lead with TVPI.
- Most of a venture fund's value is unrealized until late in its life. Always
  show DPI next to TVPI so readers see how much is realized.

### Public market equivalent (KS-PME)

Only if the finance profile names an index **and** you have index levels from
a cited source. Never assume index levels.

```
KS-PME = ( Σ Dist_t × (I_T ÷ I_t) + NAV_T ) ÷ ( Σ Contrib_t × (I_T ÷ I_t) )
```

`I_t` is the index level on the cash flow date and `I_T` on the as-of date.
KS-PME > 1.0 means the fund beat the index. Do not quote private-market
quartile rankings unless the finance profile lists a licensed benchmark.

## NAV roll-forward

For the quarter and year to date:

| Line | Amount |
| --- | --- |
| Beginning NAV | |
| + Contributions | |
| − Distributions | |
| + Realized gains / (losses) | |
| + Change in unrealized gains / (losses) | |
| − Management fees and fund expenses | |
| − Change in accrued carried interest | |
| = Ending NAV | |
| Check: computed − reported ending NAV | should be 0 |

## Pacing

- Commitment, PIC, and unfunded commitment; % called
- Capital calls by year; expected remaining calls if Chronograph has a
  forecast (label it `Forecast`)
- Reserves for follow-ons by company, if recorded

## Reconciliation

| Metric | Computed | Chronograph | Difference | Explanation |
|---|---|---|---|---|

Differences above 0.01x for multiples or 50 bps for IRR need an explanation
(for example, different as-of dates or treatment of recallable
distributions). If you cannot explain it, add an Open Question.

## When marks change

If the Valuation Analyst proposes marks that change NAV, re-run TVPI, RVPI,
and net IRR with the proposed NAV and show both: `Reported (Chronograph)` and
`With proposed marks`.

## Template

```markdown
# Fund performance: <Fund> (<YYYY-Qn>)
Confidential — Internal Only. Vintage <year>. As of <date>.

## Summary
## Headline metrics (net and gross)
## NAV roll-forward
## Cash flows and pacing
## PME (if available)
## Contribution by company        ← from bip-fin-attribution
## Reconciliation with Chronograph
## Open questions
## Sources
```

Attach the .xlsx with the dated cash flow ledger and XIRR formulas.
