# BIP Capital Finance Team Profile

The CFO's principal fills this in. Every finance-team agent reads it at the
start of a task. A field marked `TODO` has no value yet; agents follow the
note beside it and say in their output that the field is unset.

Last updated: 2026-12-11 (initial values adopted from the recommended defaults).

## Firm and portfolio

- **Firm type:** Venture capital
- **Portfolio:** Almost entirely technology companies, mostly B2B software;
  minority positions in preferred stock
- **Stages held:** TODO [default: Early through Late; the Company Analyst
  records each company's stage in its review]

## Scope

- **Funds in scope:** TODO [default: every fund the Chronograph Analyst finds
  in Chronograph; the first data pack of each quarter lists them]
- **Portfolio companies in scope:** TODO [default: every active (unrealized or
  partially realized) investment in the funds in scope]
- **Reporting currency:** USD
- **Fiscal year:** Calendar year

## Review calendar

- **Review cadence:** Quarterly
- **Review starts:** 45 days after quarter end (time for portfolio companies
  to report into Chronograph)
- **Company reviews and data packs due:** 60 days after quarter end
- **Valuation marks due to the CFO:** 65 days after quarter end
- **CFO summary due:** 75 days after quarter end
- **Ad hoc requests:** Allowed; the CFO assigns them

## Thresholds

- **Material variance (KPI vs. budget or prior period):** ±10% and at least
  $100K, or ±20% for any headline KPI (ARR, revenue, net burn, cash)
- **Mark change that needs a written explanation:** ±10% quarter over quarter
- **Stale data:** latest Chronograph data more than one quarter older than
  the review quarter
- **Watchlist triggers:** see `bip-fin-watchlist`; overrides go here: None

## Valuation

- **Valuation policy:** draft at
  [`../../bip-fin-valuation-marks/references/valuation-policy.md`](../../bip-fin-valuation-marks/references/valuation-policy.md).
  Until the principal adopts it, marks are labeled `Proposed — policy not
  adopted`.
- **Valuation approver:** TODO [default: the board; the CFO requests a
  Paperclip approval]

## Benchmarks

- **Public index for PME:** TODO [default: Nasdaq Composite total return,
  as a technology-weighted benchmark for a venture portfolio; the Fund
  Performance Analyst uses it only if index levels are supplied in a cited
  source]
- **Public software comparables:** TODO [default: public SaaS companies from
  company filings; the Valuation Analyst cites each one]
- **Licensed private-market benchmark (e.g. Cambridge, Burgiss, PitchBook):**
  None licensed; do not quote quartile rankings

## Chronograph

- **Spend cap per new session (`--max-usd`):** 2
- **Monthly Chronograph spend budget:** TODO [default: $100; the Chronograph
  Analyst reports spend in each data pack and stops at the budget]

## Approvals and contacts

- **Board approver for external release and final marks:** The principal
- **Compliance reviewer:** Compliance Manager (`bip-compliance-review`)
- **Branded materials:** Branding Manager
