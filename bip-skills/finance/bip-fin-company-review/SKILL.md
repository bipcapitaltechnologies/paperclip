---
name: bip-fin-company-review
version: 2026.12
description: >
  Detailed financial analysis of a BIP Capital venture portfolio company
  (almost all technology, mostly B2B software) for the `company-review`
  document: stage classification, ARR and revenue growth, SaaS unit economics
  (net new ARR, retention, burn multiple, Rule of 40, CAC payback), margins,
  cash burn and runway, financing needs, venture debt and covenants, earnings
  normalization for profitable companies, and a written assessment. Includes
  formulas and the template. Use for "company review," "analyze <company>'s
  financials," "ARR," "runway," "burn," "SaaS metrics," "unit economics," or
  any portfolio company financial question. Load bip-fin-ground-rules first;
  use bip-fin-kpi-variance for budget and prior-period variance.
---

# BIP Capital: Portfolio Company Financial Review

The questions this skill answers: is this company growing efficiently, how
long can it operate on its current cash, when does it need to raise again,
and what should the CFO worry about?

BIP Capital is a venture firm and almost every portfolio company is a
technology company. Most are not yet profitable. Lead with growth, efficiency,
and runway; treat EBITDA as a secondary measure unless the company is near
profitability.

Read `bip-fin-ground-rules` and the finance profile first. Get data through a
data request (ground rules section 4); ask for at least 8 quarters of
financials and KPIs (ARR, customers, retention, headcount, cash, burn), the
current budget, the last financing, and any venture debt terms in one
request.

## 1. Stage and focus

Classify the company and say which stage you used:

| Stage | Definition | Focus of the review |
| --- | --- | --- |
| Pre-revenue | No recurring revenue yet | Burn, runway, milestones vs. plan, next financing |
| Early | ARR under $5M | ARR growth, net new ARR, burn multiple, runway |
| Growth | ARR $5M–$25M | Growth vs. efficiency (burn multiple, Rule of 40), retention, gross margin, runway |
| Late | ARR over $25M | Rule of 40, path to profitability, gross and operating margin, retention |
| Profitable | Positive EBITDA for the last 2 quarters | Margins, earnings normalization, cash generation, growth durability |

If the company is not a recurring-revenue business (for example hardware or
marketplace), use revenue in place of ARR, and gross merchandise value or
take rate where the data pack has them. Say so in the summary.

## 2. Growth

Quarterly table (8 quarters plus TTM and the current-year budget):

| Line | Formula |
| --- | --- |
| ARR (or revenue run-rate) | Data pack, with its definition |
| ARR growth YoY | (ARR_t ÷ ARR_t−4q) − 1 |
| Net new ARR | ARR_t − ARR_t−1q |
| ARR bridge, where reported | New + Expansion − Contraction − Churn = Net new ARR |
| Revenue and revenue growth QoQ, YoY | (Revenue_t ÷ Revenue_t−n) − 1 |
| Recurring share of revenue | Recurring revenue ÷ Total revenue |
| Customers and average ARR per customer | ARR ÷ Customers |

Comment on the trend over 8 quarters, not just the latest quarter: is growth
speeding up, steady, or slowing?

## 3. Unit economics and efficiency

Use a metric only if its inputs are in the data pack. Never back into an
input.

| Metric | Formula |
| --- | --- |
| Gross margin | Gross profit ÷ Revenue. Note if hosting or support costs are below the line |
| Net revenue retention (NRR) | Data pack value, with its definition (cohort or ARR-based) |
| Gross revenue retention (GRR) | Data pack value; ≤ 100% by definition |
| Burn multiple | Net burn ÷ Net new ARR, same period. Not meaningful if net new ARR ≤ 0; write `n/m` and say why |
| Rule of 40 | Revenue (or ARR) growth YoY % + EBITDA margin % (or FCF margin %; state which) |
| CAC payback (months) | S&M spend_t−1q ÷ (Net new ARR_t × Gross margin) × 12 |
| Opex by function | S&M, R&D, G&A as % of revenue |
| ARR per employee | ARR ÷ Headcount (FTEs) |

## 4. Burn, runway, and financing

This is the most important section for most venture companies.

- **Net burn (monthly):** (Cash_start − Cash_end + Equity and debt raised in
  the period − Debt repaid in the period) ÷ months in the period. Use the last
  3 months, or the last quarter if monthly data is not available. State
  which.
- **Runway (months):** Cash_end ÷ average monthly net burn. If the company is
  cash-flow positive, write "Cash-flow positive" instead of a number.
- Also show runway at the budgeted burn, if the budget has it.
- **Cash-out date:** the quarter-end plus the runway, as a month and year.
- **Next financing:** the date of the last round, the amount raised, and
  months since. A company typically needs to start a raise 6–9 months before
  its cash-out date; flag if it is inside that window.
- Show undrawn venture debt separately. Do not include it in runway unless it
  is available without conditions (for example, no milestone or equity
  raise required).

## 5. Venture debt and covenants

Many companies have none. If the data pack lists a facility, record the
lender, amount drawn and undrawn, maturity, interest-only period, rate, and
warrants. Covenants are usually minimum cash, minimum revenue, or a
material-adverse-change clause. For each financial covenant:

- **Headroom** = (Actual − Covenant level) ÷ Covenant level, signed so that
  negative means a breach
- Flag headroom under 10%, and any covenant that will be breached on the
  current trend within two quarters
- Note when the interest-only period ends and amortization starts, and what
  that does to burn

If the company has a facility but the data pack has no covenant terms, write
"Covenant terms not in Chronograph" in Open Questions.

## 6. Profitability and earnings normalization

For **Late** and **Profitable** companies, add EBITDA, EBITDA margin, and net
income to the growth table, and show reported EBITDA, each adjustment with
its evidence, and adjusted EBITDA. Rules:

- Add back only items the data pack or a cited company report identifies as
  one-time. If an item recurred in two of the last four years, it is
  recurring.
- Show stock-based compensation as a separate line. Do not add it back in the
  headline figure unless the CFO asks.
- An adjustment without evidence goes in Open Questions, not in the table.

For earlier-stage companies, show the operating loss and its trend in one
line, and skip the normalization table.

## 7. Balance sheet

- Cash and equivalents, venture debt, net cash (cash − debt)
- Deferred revenue and its change (a sign of billings ahead of revenue)
- AR and DSO = AR ÷ Revenue_quarter × 91 (state the day count)

## 8. Assessment

Write 5–10 sentences:

- Overall direction: improving, stable, or deteriorating, and why
- Growth vs. efficiency: is the company buying growth efficiently (burn
  multiple, Rule of 40) for its stage?
- The two or three numbers that matter most this quarter
- Runway and financing risk with a date (e.g. "cash-out July 2027 at current
  burn; last raised 20 months ago")
- What the Valuation and Watchlist Analysts should look at (for example,
  progress since the last round)

No recommendation about selling, holding, follow-on investment, or bridge
financing. That is for the CFO and the board.

## Template

```markdown
# Company review: <Company> (<YYYY-Qn>)
Confidential — Internal Only. Fund: <fund>. Stage: <stage>. Latest data: <as-of date>.
Data status: <Current | Stale — latest data <date>>

## Summary
## Growth (<currency, units>)
## Unit economics and efficiency
## Burn, runway, and financing
## Venture debt and covenants
## Profitability and earnings normalization   ← Late / Profitable only
## Balance sheet
## Variance vs. budget and prior period   ← from bip-fin-kpi-variance
## Assessment
## Open questions
## Sources
```

Attach the supporting .xlsx with the quarterly tables and formulas.
