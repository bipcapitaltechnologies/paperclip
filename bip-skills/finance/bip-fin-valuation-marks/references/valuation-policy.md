# BIP Capital Valuation Policy (DRAFT)

**Status: DRAFT — not adopted.** The principal and BIP Capital's auditors
review and adopt this policy. Until then, marks produced under it are labeled
`Proposed — policy not adopted`. A field marked `TODO` has no value yet; the
Valuation Analyst uses the default beside it and says so.

Last updated: 2026-12-11.

## 1. Standard

- **Fair value definition:** the price that would be received to sell an
  asset in an orderly transaction between market participants at the
  measurement date (ASC 820). Portfolio investments are generally Level 3.
- **Guidance followed:** International Private Equity and Venture Capital
  Valuation (IPEV) Guidelines, current edition; AICPA Accounting and
  Valuation Guide for PE/VC investments.

## 2. Frequency and governance

- **Frequency:** Quarterly, as of each calendar quarter end
- **Preparer:** Valuation Analyst agent
- **Reviewer:** CFO agent
- **Approver:** TODO [default: the board approver in the finance profile]
- **Independent third-party valuation:** TODO [default: none; flag any
  position over 10% of fund NAV for the approver to consider]
- **Auditor:** TODO

## 3. Methods

- **Portfolio:** minority positions in preferred stock of venture-backed
  technology companies, mostly B2B software.
- **Priority:** price of the last arm's-length round, calibrated and rolled
  forward for company progress and public software multiples; recent
  transaction price alone only when the round is arm's length, recent, and
  nothing material has changed.
- **Recent transaction window:** 12 months, unless a material event occurs
  earlier.
- **Multiple basis:** TODO [default: EV/current ARR for recurring-revenue
  companies; EV/NTM revenue for other revenue-generating companies; EV/TTM
  EBITDA only for profitable companies with EBITDA margin above 15%;
  milestone-adjusted last round for pre-revenue companies]
- **Comparable sources:** TODO [default: public software company filings and
  public transaction announcements only; no licensed database]
- **Allocation for preferred structures:** TODO [default: OPM back-solved to
  the last round price; PWERM or hybrid when an exit or down scenario is
  near-term; fully diluted ownership only when equity value is well above
  total liquidation preferences]
- **Volatility for OPM:** TODO [default: median volatility of the public
  software comparables, cited]
- **Discount for lack of marketability:** TODO [default: none applied outside
  OPM; any discount must be justified in writing]

## 4. Specific situations

- **Down round or bridge at lower price:** mark to the new round price
  unless the round was not arm's length; explain any difference.
- **Distress:** if runway is under 6 months with no committed financing,
  consider a recovery analysis.
- **Pending sale:** use the signed price, discounted for time and the
  probability of closing.
- **Debt investments:** TODO [default: amortized cost unless impaired; test
  for impairment against enterprise value coverage]
- **Foreign currency:** translate at the quarter-end spot rate from a cited
  source.

## 5. Thresholds

- **Mark change needing written explanation:** see the finance profile
  (default ±10% QoQ)
- **Back-testing:** on each exit, compare the exit price with the last two
  marks and record the difference in the next quarter's valuation package.

## 6. Documentation

Each quarter's `valuation-marks` document and model are retained on the
quarter's review issue. Approved marks are not changed after approval; a
correction is recorded as a new approval with the reason.
