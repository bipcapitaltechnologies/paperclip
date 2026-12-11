---
name: bip-compliance-sec-marketing-rule
version: 2026.12
description: >
  Reviews BIP Capital marketing materials against the SEC investment adviser
  Marketing Rule (Advisers Act Rule 206(4)-1) and related SEC requirements: the
  seven general prohibitions, testimonials and endorsements, third-party ratings,
  Rule 206(4)-8 antifraud for pooled vehicles, Regulation D general solicitation
  limits for private funds, and recordkeeping under Rule 204-2. Use when
  reviewing any adviser advertisement, fund deck, pitch book, strategy page,
  investor letter that offers services, or paid testimonial. Usually invoked by
  bip-compliance-review; performance details go to bip-compliance-performance.
---

# SEC Marketing Rule Review

Applies to advertisements by BIP's registered investment adviser entities (see
the firm profile in `bip-compliance-review/references/firm-profile.md`). For
whether something counts as an advertisement, use
`bip-compliance-review/references/classification.md`.

Performance gets a deeper review in `bip-compliance-performance`. This skill
covers the performance requirements only at the level of the general
prohibitions.

## 1. The seven general prohibitions: Rule 206(4)-1(a)

Check every advertisement against each paragraph. These apply to the whole
piece: the text, the charts, the images, the layout, and what is left out.

| Paragraph | Prohibition | What to look for |
| --- | --- | --- |
| (a)(1) | An untrue statement of a material fact, or omitting a material fact needed to keep a statement from being misleading | Facts that are wrong or out of date: AUM, team size, number of portfolio companies, years of history. Results without the context needed to understand them. |
| (a)(2) | A material statement of fact that the adviser does not have a reasonable basis to believe it can substantiate on SEC demand | Every factual claim needs support on file. Log each one with `bip-compliance-claims-language`. |
| (a)(3) | Information that would reasonably be likely to cause an untrue or misleading implication or inference about a material fact | Accurate statements that mislead together: a chart scale that exaggerates growth, logos of well-known portfolio companies that imply typical results, "partnering with" language that implies an endorsement. |
| (a)(4) | Discussing potential benefits without fair and balanced treatment of the material risks or limitations | Benefits in large type with risks in small footnotes. Words such as "downside protection," "steady income," or "uncorrelated" without the matching risks (illiquidity, loss of capital, leverage, concentration, valuation uncertainty). |
| (a)(5) | Referencing specific investment advice in a way that is not fair and balanced | Case studies and portfolio-company spotlights that show only winners. Showing selected exits without a fair basis for choosing them. |
| (a)(6) | Including or excluding performance results, or time periods, in a way that is not fair and balanced | Start dates chosen to flatter. Leaving out a weak fund or vintage. Showing only the best-performing strategy. |
| (a)(7) | Being otherwise materially misleading | A catch-all. Use it for problems that fit nowhere else, and explain why. |

**Case studies and portfolio spotlights.** These are "specific investment
advice" under (a)(5). Common acceptable approaches use objective, consistently
applied selection criteria that are disclosed; show every investment meeting
those criteria, or offer the full list; and state that the investments shown
are not representative of all investments and that results were not achieved
for all. Flag any spotlight that lacks a stated selection basis.

## 2. Testimonials and endorsements: Rule 206(4)-1(b)

A **testimonial** is a statement by a current client or private fund investor
about their experience with the adviser. An **endorsement** is a statement by
someone who is not a client or investor indicating approval, support, or
recommendation of the adviser. Paying for either, whether in cash or in kind,
makes it an advertisement.

Check the following:

1. **Required disclosures, stated clearly and prominently** (the SEC expects
   them in or next to the testimonial itself, not in a distant footnote):
   - whether the person is a current client or investor, or not;
   - whether the person was compensated, directly or indirectly; and
   - a brief statement of any material conflict of interest.
   For compensated testimonials or endorsements, also disclose the material
   terms of the compensation arrangement and the conflicts it creates.
2. **Oversight:** the adviser must have a reasonable basis to believe the
   testimonial or endorsement complies with the rule.
3. **Written agreement:** required for compensated promoters. The exceptions
   are affiliated personnel and de minimis compensation (the rule sets the
   threshold at $1,000 or less in the preceding 12 months; confirm the current
   figure).
4. **Disqualification:** compensated promoters subject to bad-actor events
   generally may not be used. Confirm that the firm's check was performed.
5. **Look for indirect testimonials:** investor quotes in press coverage, a
   LinkedIn post by a portfolio-company founder reshared by BIP, "as featured
   in" logos, or employee posts praising the firm. Each needs a decision on
   whether BIP adopted it. The digital skill covers adoption and entanglement.

Portfolio-company founders praising BIP as an investor are usually
**endorsements** (they are not advisory clients). Flag them under (b).

## 3. Third-party ratings: Rule 206(4)-1(c)

Covers rankings, awards, "top-quartile" quartile placements from a
third-party data provider, and "best of" lists.

1. **Reasonable basis** to believe that any questionnaire or survey behind the
   rating was designed to make it equally easy to give favorable and
   unfavorable answers, and was not designed to produce a predetermined
   result.
2. **Required disclosures, clear and prominent:**
   - the date the rating was given and the period of time it is based on;
   - the identity of the third party that created the rating; and
   - whether compensation was provided, directly or indirectly, in connection
     with obtaining or using the rating. This includes subscription fees and
     licensing fees for use of the rating or logo.
3. **Fair presentation:** do not show an old award as current. Do not show a
   rating without its category and universe (for example, "top quartile among
   2019-vintage U.S. venture funds per <provider>, as of <date>").

Quartile and ranking claims based on performance must also go through
`bip-compliance-performance`.

## 4. Pooled-vehicle antifraud: Rule 206(4)-8

For anything sent to investors or prospective investors in a BIP private fund
or other pooled vehicle, false or misleading statements are prohibited whether
or not the material is an advertisement. This covers quarterly letters, capital
call notices that include commentary, and annual meeting decks. Apply the (a)(1)
and (a)(3) tests to these as well.

## 5. Regulation D general solicitation

Securities Act exemption issues are not Marketing Rule issues, but they show up
in marketing review all the time.

- **Rule 506(b) funds:** no general solicitation or general advertising. Public
  channels that identify a fund that is raising, or invite people to invest in
  it, are a **Blocker** referred to the CCO or counsel. This includes websites,
  social media, podcasts, conference stage remarks, press releases, and
  untargeted email.
- **Rule 506(c) funds:** general solicitation is allowed. Confirm that the
  material does not suggest anyone can invest, and that it states the offering
  is limited to verified accredited investors (follow the firm-profile
  language).
- **Investor-eligibility language** must match the actual eligibility standard:
  accredited investor, qualified client, or qualified purchaser.
- **Registered offerings (for example, a public BDC):** Securities Act
  communication rules apply. Refer to counsel. Note Rule 156 (investment
  company sales literature) and Rule 482 where counsel confirms they apply.

## 6. Other SEC checks

- **No implied SEC approval.** Do not state or imply that the SEC (or any
  regulator) approved, reviewed, or endorsed the adviser, the fund, or the
  performance calculation. "SEC-registered" is factual. "SEC-approved" is
  prohibited. Registration does not imply a level of skill or training; flag
  any language that suggests it does.
- **Form ADV consistency.** Strategy descriptions, fee statements, AUM, and
  conflicts in the material must not contradict Form ADV Part 2A. Flag
  apparent contradictions as a principal note. ADV Part 1A Item 5.L asks
  marketing questions (performance, testimonials, ratings), so the ADV answers
  must stay consistent with what marketing actually uses.
- **Fees and expenses.** Statements about fees must be accurate and complete.
  "Low fees" requires substantiation and context.

## 7. Recordkeeping: Rule 204-2

Remind the requester that the firm must keep:

- a copy of every advertisement disseminated (Rule 204-2(a)(11));
- records supporting the performance shown, including the calculations
  (Rule 204-2(a)(16));
- records of testimonial and endorsement disclosures, promoter agreements, and
  third-party rating questionnaires and compensation; and
- records for five years from the end of the fiscal year of last use, with the
  first two years in an appropriate office of the adviser.

## Currency check

These items change more often than the rule text. Verify them against current
sources before relying on them, and raise a principal note if you cannot:

- SEC staff Marketing Rule FAQs, especially on extracted performance, net
  performance, and model fees.
- SEC Division of Examinations risk alerts on the Marketing Rule.
- Recent SEC enforcement actions on testimonials, hypothetical performance, and
  third-party ratings.
- The de minimis compensation threshold for promoters.
- Form ADV Item 5.L instructions.

## Output

Return findings in the format of
`bip-compliance-review/references/report-template.md`, with severity, location,
quote, issue, rule citation, and fix. If running on your own (not through the
orchestrator), produce the full report.
