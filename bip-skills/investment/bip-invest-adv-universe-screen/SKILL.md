---
name: bip-invest-adv-universe-screen
version: 2026.12
description: >
  Screens the full universe of registered investment advisers (RIAs) for BIP
  Capital acquisition and minority-stake targets using the SEC's monthly Form
  ADV bulk data files ("Information About Registered Investment Advisers and
  Exempt Reporting Advisers") and, for state-registered firms, IAPD records.
  Covers downloading and loading the file, mapping Form ADV Part 1A items to
  screen fields, applying the thesis filters, scoring with the thesis
  scorecard, and producing the screen-results CSV and document. Use for
  "screen the RIA universe," "find targets," "build a target list,"
  "quarterly screen," "which RIAs fit," or "filter advisers by AUM." Load
  bip-invest-thesis-criteria first.
---

# BIP Capital: Form ADV Universe Screen

The screen turns about 15,000 SEC-registered advisers into a ranked short list
the CIO can act on. Read `bip-invest-thesis-criteria` and the thesis profile
first. The filters come from the profile, not from you.

## 1. Get the data

| Source | Covers | Use |
| --- | --- | --- |
| SEC monthly Form ADV data file ("Information About Registered Investment Advisers and Exempt Reporting Advisers", on the SEC's Form ADV data / FOIA frequently requested documents page) | Every SEC-registered adviser and exempt reporting adviser, one row per firm, current Part 1A answers | The primary screen |
| SEC historical Form ADV Part 1 data files | Prior filings by firm | Growth history (see `bip-invest-growth-signals`) |
| IAPD (adviserinfo.sec.gov) firm pages | SEC- and state-registered firms, including filed Part 2 brochures | State-registered firms and spot checks |

Rules:

- Send the `sec_user_agent` from the thesis profile on every automated
  request to sec.gov and stay under 10 requests per second. If it is `TODO`,
  stop and ask the CIO.
- Use the most recent monthly file. Record its file name and publication date
  in the screen document; every figure in the screen is "as of" that file.
- The SEC file does not include state-registered advisers. If the thesis
  profile allows state-registered firms, screen them separately from IAPD
  firm records and label them `State-registered` in the results. Expect
  thinner data.
- Save the raw file as an attachment on the sourcing issue so the screen can
  be reproduced.

## 2. Load and map fields

Column headers in the SEC file are named after the Form ADV item (for
example, `5F(2)(c)`), and they change between vintages. Map columns using
[`references/adv-field-map.md`](references/adv-field-map.md) and check every
mapping against the header row of the file you downloaded. If a column is
missing or renamed, note it in the screen document. Do not guess.

Load with Python (pandas) or the `xlsx` skill. Treat every column as text on
load, then convert the numeric fields. Blank is not zero: keep blanks as
missing.

## 3. Apply filters (in this order)

Record how many firms remain after each step. The CIO reads this funnel first.

1. **Registration status:** SEC-registered (Item 2.A), not exempt reporting
   advisers. Drop firms whose latest filing is an ADV-W (withdrawal).
2. **AUM band:** total regulatory AUM, Item 5.F(2)(c), inside the thesis band.
3. **Client type:** individuals plus high-net-worth individuals (Item 5.D rows
   a and b) as a share of total RAUM ≥ the thesis threshold [default 60%].
4. **Fee basis:** Item 5.E(1) (percentage of AUM) is checked. Flag, do not
   drop, firms that also check 5.E(5) commissions or 5.E(6) performance-based
   fees.
5. **Minimum clients:** Item 5.C(1) ≥ the thesis minimum.
6. **Employees:** Item 5.A inside the thesis range.
7. **Geography:** main office state (Item 1.F) in the target regions.
8. **Exclusions:** apply the thesis exclusions. Common ones:
   - Affiliated broker-dealer as a primary business (Item 6.A(1), 7.A(1))
   - PE-controlled or consolidator-owned (Schedule A or B entity owners with
     ownership code D or E; see `bip-invest-ownership-structure` for the
     definitive read)
   - Disciplinary disclosures (Item 11 any "Yes"): **flag, do not drop**. The
     Regulatory Analyst decides what is disqualifying.

## 4. Derived fields

Compute these for every surviving firm and label them as derived:

| Field | Formula |
| --- | --- |
| `aum_per_client` | 5.F(2)(c) ÷ 5.C(1) |
| `aum_per_account` | 5.F(2)(c) ÷ 5.F(2)(f) |
| `discretionary_pct` | 5.F(2)(a) ÷ 5.F(2)(c) |
| `individual_aum_pct` | (5.D(a) RAUM + 5.D(b) RAUM) ÷ 5.F(2)(c) |
| `hnw_aum_pct` | 5.D(b) RAUM ÷ 5.F(2)(c) |
| `aum_per_advisory_employee` | 5.F(2)(c) ÷ 5.B(1) |
| `est_revenue` | **Estimate:** RAUM × an assumed blended fee (default 0.85%, or the thesis value). Label it and state the fee used |

## 5. Score and rank

Score every surviving firm with the scorecard in `bip-invest-thesis-criteria`
section 4. From bulk data alone you can score AUM band, client mix, fee basis,
regulatory record (Item 11 flags only), and geography. Score growth after
running `bip-invest-growth-signals`, and succession after
`bip-invest-succession-signals`. Leave culture/structure blank (`n/a`) and
report the score as "out of N available points" until it is filled in.

Apply the automatic holds from the thesis skill. Held firms stay in the
results with `hold_reason` filled in.

## 6. Output

Attach `screen-results-<YYYY-MM>.csv` to the sourcing issue with one row per
surviving firm, sorted by score, using these columns:

```
rank, firm_legal_name, firm_business_name, crd, sec_number, main_office_city,
main_office_state, registration_type, raum_total, raum_discretionary,
accounts_total, clients_total, employees_total, advisory_employees,
aum_per_client, individual_aum_pct, hnw_aum_pct, fee_pct_aum, fee_commissions,
fee_performance, has_bd_affiliate, item11_any_yes, raum_growth_1y,
raum_growth_3y_cagr, client_growth_1y, succession_signal, score,
score_points_available, hold_reason, source_file, source_file_date
```

Write the `screen-results` document on the sourcing issue:

1. Source file name and date, and the thesis profile values used (state any
   defaults)
2. The filter funnel (count after each step)
3. Top 25 table: rank, firm, CRD, state, RAUM, clients, score, one-line note
4. Firms flagged for Item 11 disclosures or holds (for the Regulatory Analyst)
5. Data gaps and mapping notes
6. Recommended firms for full target profiles (default: top 10)

## Quality checks

- The funnel counts add up and the first count matches the file's row count
- RAUM is in dollars, not thousands, and spot-checks against three IAPD pages
- No firm was dropped for an Item 11 flag
- Every estimate is labeled
