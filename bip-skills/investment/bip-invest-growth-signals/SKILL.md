---
name: bip-invest-growth-signals
version: 2026.12
description: >
  Measures growth for BIP Capital RIA targets from historical Form ADV
  filings: regulatory AUM (RAUM) change, client and account growth, headcount
  and advisory-staff growth, new offices and custodians, and an estimated
  split of AUM growth into market movement and organic net flows. Covers which
  historical files and IAPD filing histories to use, the formulas, why the
  organic estimate is only an estimate, and how to score growth on the thesis
  scorecard. Use for "how fast is this RIA growing," "organic growth," "AUM
  growth," "growth screen," "net new assets," or scoring the growth criterion.
  Load bip-invest-thesis-criteria first.
---

# BIP Capital: Growth Signals

Growth tells the CIO whether a firm is winning clients or riding the market.
Form ADV gives you the raw history; you turn it into rates and a labeled
estimate of organic growth.

## 1. Data

- **Annual amendments:** every adviser files an annual updating amendment
  within 90 days of fiscal year end, so each firm has roughly one RAUM figure
  per year. Use the annual amendment for each year, not interim
  other-than-annual amendments, so the periods line up.
- **Sources:** the SEC historical Form ADV Part 1 data files (one per
  period) for screens across many firms; the IAPD filing history for a
  single firm.
- Use the `sec_user_agent` from the thesis profile and stay under 10
  requests per second.
- Record each data point's filing date. Fiscal years differ between firms. A
  firm with a June fiscal year reports June RAUM, so state the "as of" date and
  do not compare it to a December firm without saying so.

## 2. Metrics

Compute for 1 year, and as a CAGR over 3 and 5 years when the history exists:

| Metric | Source items | Formula |
| --- | --- | --- |
| RAUM growth | 5.F(2)(c) | (RAUM_t ÷ RAUM_t−n)^(1/n) − 1 |
| Discretionary RAUM growth | 5.F(2)(a) | Same |
| Client growth | 5.C(1) | Same. 5.C(1) can be a range; use the midpoint and say so |
| Account growth | 5.F(2)(f) | Same |
| HNW client growth | 5.D(b) count | Same |
| Headcount growth | 5.A | Same |
| Advisory staff growth | 5.B(1) | Same |
| AUM per client trend | 5.F(2)(c) ÷ 5.C(1) | Rising usually means moving upmarket |
| Office count change | Schedule D 1.F | New offices are a growth investment signal |
| Custodian change | Schedule D 5.K(3) | A new custodian can mean a breakaway team joined |

## 3. Estimated organic growth (always label as Estimate)

Form ADV does not report net flows. Estimate them:

```
market_return   = blended benchmark return over the period
                  (default 60% MSCI ACWI / 40% Bloomberg US Aggregate;
                   use the thesis value if set)
expected_raum   = RAUM_start × (1 + market_return)
est_net_flows   = RAUM_end − expected_raum
est_organic_pct = est_net_flows ÷ RAUM_start
```

State the limits every time you report it:

- The firm's real allocation may differ from the benchmark (an equity-heavy
  book in an up year looks like organic growth that isn't there).
- Fees withdrawn from accounts reduce RAUM and look like outflows.
- Acquisitions and advisor hires add RAUM that is not organic. Check for them
  (step 4) and remove them if you can identify them.
- RAUM definitions can change between filings (for example, the firm starts
  counting held-away assets it advises on).

Cross-check with client growth. A firm with an estimated 8% organic AUM growth
and flat client counts is probably gaining from existing clients or a few large
relationships, not winning new clients.

## 4. Inorganic events

Look for and list:

- A jump in RAUM or advisory staff of more than 25% in one year
- New offices or new IARs joining in bulk (IAPD employment histories show
  the start date at this firm)
- Brochure (Part 2A) language about a merger, acquisition, or team joining
- Form ADV filings by a firm that merged into this one (it files an ADV-W)

Report organic growth both including and excluding the identified events.

## 5. Score

On the thesis scorecard, organic growth is scored relative to the screen:

| Score | Rule (default) |
| --- | --- |
| 3 | Estimated 3-year organic CAGR in the top quartile of the screen |
| 2 | Second quartile |
| 1 | Positive but bottom half |
| 0 | Negative (shrinking excluding markets) |

If there is less than three years of history, use what exists and note it.

## 6. Output

- In a screen: fill `raum_growth_1y`, `raum_growth_3y_cagr`, and
  `client_growth_1y` in the screen CSV, plus `est_organic_3y` if you computed
  it.
- For one firm: a **Growth** section in the `target-profile` document with a
  year-by-year table (fiscal year end, RAUM, discretionary RAUM, clients,
  accounts, employees, advisory staff, filing date), the metrics, the organic
  estimate with its method and caveats, and the inorganic events found.
