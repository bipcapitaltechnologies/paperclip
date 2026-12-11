---
name: bip-invest-revenue-quality
version: 2026.12
description: >
  Assesses the quality of an RIA target's revenue for BIP Capital: recurring
  versus non-recurring mix, fee schedule and breakpoints, effective fee rate,
  fee compression risk, billing method (advance or arrears, AUM basis), and
  sensitivity to market moves. Estimates revenue from public Form ADV data in
  Preliminary DD and verifies it against the data room in Full DD. Use for
  "revenue quality," "fee analysis," "effective fee rate," "estimate revenue,"
  "fee compression," "revenue mix," or the revenue section of the
  financial-dd document. Load bip-invest-thesis-criteria first.
---

# BIP Capital: Revenue Quality

The question this skill answers: how much of the target's revenue will still
be there in three years, and how much does it move with the market?

Read `bip-invest-thesis-criteria` and the thesis profile first. Pull the
target's filings through the Regulatory & SEC Filings Analyst's
`regulatory-report` where it exists; do not re-research what they have
already cited.

Write results into the **Revenue quality** section of the `financial-dd`
document on the deal issue.

## Preliminary DD (public data only)

Every revenue figure in this stage is an **Estimate**. Say so in the table
header and show the method.

1. **Regulatory AUM (RAUM):** Form ADV Part 1A Item 5.F (discretionary and
   non-discretionary separately).
2. **Fee schedule:** Form ADV Part 2A Item 5 (Fees and Compensation). Record
   every tier, minimum fee, planning or retainer fee, and any performance
   fee (Item 6).
3. **Compensation types:** Part 1A Item 5.E (percentage of AUM, hourly,
   fixed, commissions, performance-based). Note which boxes are checked.
4. **Estimate revenue:**
   - Asset-based: apply the tiered schedule to an assumed account size
     distribution. Default assumption: average account = RAUM ÷ accounts
     (Item 5.F), and all accounts at that average. State the assumption.
   - Apply a realization discount for negotiated fees. Default 10%, unless
     the brochure says fees are non-negotiable.
   - Add planning or retainer revenue only if the brochure gives a fee and
     Item 5.G or 5.H suggests the volume. Otherwise leave it out and say so.
   - Present a low, base, and high case (for example, ±15 bps on the
     effective rate).
5. **Effective fee rate:** estimated asset-based revenue ÷ average RAUM, in
   basis points.

## Full DD (data room)

Replace the estimates with actuals. Request (through the CIO) at least: three
years of P&L, trailing-12-month billing files by account, the current fee
schedule, and any side letters or fee waivers.

1. Reconcile billed revenue to the P&L for each year. Explain any gap over 2%.
2. Rebuild the effective fee rate from billing files: total fees ÷ billed AUM.
3. Compare the effective rate to the published schedule. A large gap means
   heavy discounting.
4. Tie billed AUM to RAUM on the most recent ADV. Explain differences
   (non-billable assets, held-away assets, family accounts).

## Analysis

### Revenue mix

| Revenue type | Recurring? | TTM $ | % of total | Source |
| --- | --- | --- | --- | --- |
| Asset-based advisory fees | Recurring | | | |
| Retainer / subscription planning | Recurring | | | |
| Hourly / project planning | Non-recurring | | | |
| Commissions and trails | Non-recurring (trails semi-recurring) | | | |
| Insurance / annuity | Non-recurring | | | |
| Performance fees | Non-recurring | | | |
| Other (tax prep, 12b-1, referral fees) | Case by case | | | |

Recurring share below the thesis profile's minimum fee-based share is a
scorecard input and a risk-table item.

### Fee schedule and breakpoints

- List each tier with the marginal rate.
- Show the fee for a $1M, $3M, $5M, and $10M household.
- Note minimum fees, household aggregation rules, and family discounts.

### Fee compression

- Compare the effective rate to the published schedule and to prior years
  (prior ADV Part 2A brochures through the Regulatory Analyst, or billing
  history in Full DD).
- Flag: schedule cuts in the last three years, a rising share of large
  households at low marginal rates, flat-fee or subscription competition in
  the target's market, and accounts billed below the schedule.
- Express compression risk as the revenue impact of a 5 bps and a 10 bps cut.

### Billing method

- In advance or in arrears; quarterly or monthly.
- AUM basis: period-end value, average daily balance, or average of month-ends.
- Note: billing in advance on period-end value means this quarter's revenue
  is locked by last quarter's market, so revenue lags markets by one quarter.

### Market sensitivity

- Share of revenue that is asset-based.
- Estimated asset allocation (from brochure strategy descriptions, 13F
  holdings if filed, or the data room).
- Revenue impact of a −10% and −20% equity market move, with the lag implied
  by the billing method.

## Output

The **Revenue quality** section contains: the revenue mix table, the fee
schedule summary, the effective fee rate with its method, a compression
assessment (Low / Medium / High with evidence), billing method, market
sensitivity, and open questions for the data room. Cite every input.
