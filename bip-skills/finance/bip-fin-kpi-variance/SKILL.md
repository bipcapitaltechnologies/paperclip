---
name: bip-fin-kpi-variance
version: 2026.12
description: >
  Budget-vs-actual and period-over-period variance analysis for BIP Capital
  portfolio companies: which comparisons to run, variance formulas, the
  materiality threshold, favorable/unfavorable conventions, explaining
  variances from sourced information only, and the variance table template.
  Use for "budget vs actual," "variance," "vs plan," "missed plan," "KPI
  trend," or the variance section of the company-review document. Load
  bip-fin-ground-rules first.
---

# BIP Capital: KPI and Budget Variance

Read `bip-fin-ground-rules` and the finance profile first. Results go in the
**Variance vs. budget and prior period** section of the `company-review`.

## Comparisons

Run all three for each headline line and KPI:

1. **Actual vs. budget**, for the quarter and year to date
2. **Actual vs. prior quarter**
3. **Actual vs. same quarter last year**

Headline lines for a venture technology company: ARR, net new ARR, revenue,
gross margin, net burn, cash, customers, and headcount, plus any KPI the
company reports to Chronograph with a budget (for example NRR or pipeline).
Add EBITDA for Late and Profitable companies. For pre-revenue companies,
compare burn, cash, headcount, and the milestones in the budget or plan.

Hiring ahead of plan is a common cause of burn variance in venture
companies; compare headcount and burn variances together.

## Formulas

- **Variance** = Actual − Comparison
- **Variance %** = (Actual − Comparison) ÷ |Comparison|. If the comparison is
  zero, write `n/m` (not meaningful).
- **Margins:** show variance in percentage points (pp), not percent.
- **Favorable / unfavorable:** favorable when actual is better for the
  company. Revenue, margin, and cash above comparison are favorable; costs,
  burn, and losses above comparison are unfavorable. State it in words; do
  not rely on sign or color.

## Materiality

A variance is **material** if it meets the threshold in the finance profile
(default: ±10% and at least $250K, or ±20% for any headline KPI). Every
material variance gets an explanation line.

## Explaining variances

- Use only explanations that appear in the data pack, a company commentary
  recorded in Chronograph, or a cited document.
- If there is no explanation, write "No explanation in Chronograph" and add an
  Open Question for the CFO. Do not speculate.
- Separate timing (revenue or cost moved between quarters, YTD on track) from
  permanent variances, when the source supports it.
- Note when the budget was rebased during the year; compare against the
  budget version in Chronograph and name it.

## Template

| Metric (<currency, units>) | Actual | Budget | Var | Var % | Fav/Unfav | Prior Q | QoQ % | Same Q LY | YoY % | Material | Explanation |
|---|---|---|---|---|---|---|---|---|---|---|---|

Follow the table with a YTD table in the same format, and a one-paragraph
summary of the pattern (e.g. "revenue missed budget for the third quarter in a
row; costs held to plan").

## Trend flags for the Watchlist Analyst

Call these out in a short list at the end of the section:

- ARR or revenue below budget by more than 20% for the quarter or YTD
- Net new ARR below budget by more than 30%
- Two or more consecutive quarters of material unfavorable ARR or revenue
  variance
- Burn above budget by more than 20%, especially without matching ARR
  outperformance
- Gross margin down more than 5 pp YoY
- A plan milestone missed (pre-revenue companies)
