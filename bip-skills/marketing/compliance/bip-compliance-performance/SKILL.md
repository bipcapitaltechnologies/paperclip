---
name: bip-compliance-performance
version: 2026.12
description: >
  Reviews investment performance in BIP Capital marketing materials against the
  SEC Marketing Rule performance requirements (Rule 206(4)-1(d)) and FINRA
  standards: gross vs. net, private fund metrics (IRR, TVPI, DPI, MOIC, RVPI),
  top-quartile and ranking claims, benchmarks, time periods, extracted
  performance (single deals and case studies), hypothetical performance
  (targets, projections, model and backtested results), predecessor and related
  performance, yields and distribution rates. Use whenever any number describing
  investment results appears. Usually invoked by bip-compliance-review.
---

# Performance Review

Performance is where marketing material most often breaks the rules. Check
every number that describes investment results: in text, tables, charts,
captions, case studies, speaker notes, and image alt text.

## Step 1: Build the performance inventory

Before you judge anything, list every performance item:

| # | Location | Metric | Value | Period / as-of date | Gross or net | Fund / portfolio / deal | Type (see Step 2) | Source cited |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |

Include implied performance too: "3x return on our first exit," "doubled
investors' money," a chart of portfolio value, the logos of companies that
exited.

## Step 2: Classify each item

| Type | Definition (Rule 206(4)-1(e)) | Go to |
| --- | --- | --- |
| Actual portfolio performance | Results of an actual fund or account | Step 3 |
| Extracted performance | Performance of a subset of investments taken from one portfolio, such as a single deal, a sector sleeve, or realized deals only | Step 4 |
| Hypothetical performance | Results not actually achieved by any portfolio: **target or projected returns**, model portfolios, backtests | Step 5 |
| Related performance | Performance of one or more related portfolios with substantially similar policies, objectives, and strategies (for example, a composite) | Step 6 |
| Predecessor performance | Performance achieved by a group or person at another firm | Step 6 |

**Target IRRs, target multiples, target yields, and "projected" distribution
rates are hypothetical performance.** This is the most common private-fund
problem. Predictions of general market performance (not of the adviser's own
portfolios) are not hypothetical performance, but they still need a reasonable
basis and balance.

## Step 3: Actual performance checks

1. **Net with gross, at equal prominence: Rule 206(4)-1(d)(1).** If gross
   performance appears, net performance must also appear, with at least equal
   prominence, calculated over the same period and with the same type of
   return and methodology. Gross IRR with net IRR, gross TVPI with net TVPI.
   Equal prominence covers font size, color, placement, and order. Net figures
   in a footnote with gross figures in a headline is a **Blocker**.
2. **Time periods: (d)(2).** For portfolios other than private funds,
   results must cover 1-, 5-, and 10-year periods (or since inception, if
   shorter), each with equal prominence, ending no earlier than the most recent
   calendar year-end. **Private funds are exempt from (d)(2)**, but the general
   prohibition on unfair time periods still applies (a)(6).
3. **Fair selection: (a)(6).** Are all funds of the same strategy shown? Are
   weak vintages missing? Does a "since inception" date avoid a bad stretch?
4. **Metric definitions.** Each metric needs a definition: IRR (gross or net,
   whether it includes unrealized value, whether it uses subscription-line
   timing), TVPI, DPI, RVPI, MOIC. Also give the as-of date, and state whether
   valuations are unrealized and how they were determined. Subscription-line
   borrowing can inflate IRR; if a line was used, the effect should be
   disclosed. Flag a missing disclosure as a principal note.
5. **Unrealized values.** Where unrealized value is a material part of a
   result, disclose that it is unrealized, that it is based on the adviser's
   valuations, and that actual realized returns may differ materially.
6. **Fees used for net.** Net performance must reflect the fees and expenses
   actually charged (or a model fee that meets the rule's conditions). Confirm
   the methodology document named in the firm profile.
7. **No regulator approval: (d)(3).** No statement or implication that the SEC
   approved or reviewed a calculation.

## Step 4: Extracted performance, case studies, and single deals

- **Rule 206(4)-1(d)(5)** requires providing, or offering to provide promptly,
  the performance of the total portfolio the extract was taken from.
- **Net performance for extracts:** SEC staff FAQ positions on whether extracted
  performance needs net figures, and on how to calculate them, have changed
  over time. **Check the current SEC Marketing Compliance FAQ before you
  conclude.** Until then, flag gross-only extracts as a **Principal note**, not
  a pass.
- **Selection criteria (a)(5) and (a)(6).** Case studies need objective,
  disclosed selection criteria. Add a statement that the results are not
  representative of all investments and that an investment in the fund may not
  achieve similar results.
- **Exit logos and "notable exits" slides.** These imply performance. Treat
  them as extracted performance or specific investment advice, and apply the
  same checks.

## Step 5: Hypothetical performance, targets, and projections

Rule 206(4)-1(d)(6) allows hypothetical performance only when all of the
following are true:

1. The adviser has **adopted and implemented policies and procedures**
   reasonably designed to make sure the hypothetical performance is relevant to
   the likely financial situation and investment objectives of the intended
   audience. In practice, this means targets in material for the general public
   or a mass audience are a **Blocker**. Targets are generally only appropriate
   for audiences with the resources to analyze them, such as sophisticated
   prospective private fund investors in a targeted offering.
2. The material includes **enough information for the audience to understand the
   criteria and assumptions** behind the hypothetical: how the target was set,
   the return drivers, the leverage, fees, the holding period, and the base
   rates.
3. The material includes **enough information to understand the risks and
   limitations**: that the target is not a guarantee or prediction, that actual
   results may differ materially, and that the assumptions may not hold.
4. Targets are shown **net**, or with net at equal prominence when gross appears.
5. **FINRA:** if a broker-dealer distributes the material, projections are
   generally prohibited under 2210(d)(1)(F). See
   `bip-compliance-finra-communications`.

Also look for implied projections: "on track to return 3x," "expected annual
yield of 9%," "pro forma portfolio IRR."

## Step 6: Related and predecessor performance

**Related performance: (d)(4).** Must include all related portfolios. Excluding
some is allowed only if the advertised performance is not materially higher
than it would be with all of them included, and the time period is not
selected unfairly. Composite methodology must be disclosed.

**Predecessor performance: (d)(7).** Allowed only if all of the following are
true:

- the people primarily responsible for the results manage accounts at BIP;
- the accounts managed at the predecessor are substantially similar to those
  managed at BIP;
- all substantially similar accounts at the predecessor are included (unless
  excluding them would not produce materially higher results and the period is
  not unfairly selected);
- the material clearly and prominently discloses all relevant facts about the
  predecessor performance, including the identity of the predecessor; and
- BIP has the records needed to support the performance (Rule 204-2(a)(16)).

Team bios that show "prior fund returned 4.2x" are predecessor performance.
Flag them.

## Step 7: Rankings, quartiles, and benchmarks

- **"Top quartile," "top decile," and similar claims** need all of the
  following:
  - the data provider named (for example, Cambridge Associates, PitchBook,
    Preqin, or Burgiss);
  - the benchmark universe (strategy, geography, and vintage year);
  - the metric used (net IRR, TVPI, DPI) and whether it is net;
  - the as-of date of both the fund's data and the benchmark data;
  - the third-party-rating disclosures in
    `bip-compliance-sec-marketing-rule`, section 3, including compensation
    paid to the provider; and
  - the firm's approved footnote, **word for word**. The brand guide requires
    top-quartile DPI footnotes to match the approved text exactly. Compare
    against the library using `bip-compliance-disclosures`.
- **Quartile shopping:** if the fund is top quartile on one metric or benchmark
  but not on others, showing only the favorable one may break the (a)(6)
  fairness test. Raise a principal note and ask which benchmarks were looked
  at.
- **Benchmarks and indexes:** say why the benchmark is relevant, and disclose
  material differences (liquidity, fees, leverage, and volatility). Public
  market equivalent (PME) figures need their methodology stated.

## Step 8: Yields and distributions (income strategies)

- Do not call distributions "income" or "yield" if they may include a return of
  capital. Disclose the sources of distributions.
- Distribution rates must say whether they are annualized, the period they
  cover, and that they are not guaranteed and may change.
- Comparisons with CDs, bonds, or savings accounts need material differences
  disclosed (liquidity, FDIC insurance, and risk of loss). See FINRA 2210(d)(2)
  and SEC (a)(4).

## Step 9: Consistency

Every figure must match the source of record named in the firm profile. The
same metric must have the same value and as-of date everywhere it appears in
the piece. Charts must match tables. Add each figure to the substantiation table
in the report with "Support needed: performance calculation as of <date>."

## Currency check

Verify these before relying on them:

- SEC Marketing Compliance FAQs on extracted performance, net performance,
  model fees, and portfolio characteristics;
- SEC risk alerts and enforcement actions on hypothetical performance and
  targets; and
- ILPA performance reporting guidance (industry practice, not a rule; useful
  for definitions).

## Output

Return findings in the format of
`bip-compliance-review/references/report-template.md`. Attach the performance
inventory from Step 1 as an appendix to the report.
