---
name: bip-compliance-claims-language
version: 2026.12
description: >
  Line-by-line review of the wording in BIP Capital marketing materials for
  promissory, exaggerated, absolute, or unsubstantiated claims; superlatives;
  guarantee and safety language; misleading implications from images, logos and
  charts; "AI washing" and technology claims; ESG claims; and missing balance
  between benefits and risks. Builds the substantiation log every factual claim
  needs. Use on every marketing review (always run by bip-compliance-review), or
  on its own when a marketer asks "is this wording OK?" or wants compliant
  alternatives for a phrase.
---

# Claims and Language Review

Rules this skill applies:

- **SEC:** Advisers Act Rule 206(4)-1(a)(1)–(4) and (a)(7); Rule 206(4)-8
  (pooled vehicles).
- **FINRA (when a broker-dealer is involved):** Rule 2210(d)(1)(A), (B), (D),
  (E), and (F).

## Step 1: Read for claims

Go through the material in order: headlines, body text, charts and their
captions, images, logos, footnotes, speaker notes, alt text, and file
metadata. Pull out each **statement of fact**, **claim**, and **implication**.

## Step 2: Check each claim against the lexicon

Use [`references/red-flag-lexicon.md`](references/red-flag-lexicon.md). A word on
the list is not automatically a violation. Context decides. A listed word means
you must look at the claim and decide whether it is accurate, substantiated,
and balanced.

## Step 3: Substantiation (Rule 206(4)-1(a)(2))

Every material statement of fact needs a reasonable basis that the firm could
show the SEC on request. Log each one in the report's "Substantiation needed"
table:

- **Firm facts:** AUM (and its definition and as-of date: regulatory AUM or
  committed capital?), years in operation, number of investments, team size,
  number of exits, and capital returned.
- **Market facts:** market size, growth rates, default rates, "the private
  credit market has grown X%." Each needs a named source and a date.
- **Comparative claims:** "leading," "largest in the Southeast," "first." Each
  needs a defined comparison group, a source, and a date.
- **Process claims:** "rigorous due diligence," "proprietary sourcing." These are
  usually acceptable as descriptions if they are accurate, but "proprietary"
  must be true. Flag unsupported specifics, such as "we review 2,000 companies
  a year."

A claim without a named source and date in the material, or in the requester's
substantiation file, is at least **Required**.

## Step 4: Balance (Rule 206(4)-1(a)(4); FINRA 2210(d)(1)(A))

For each benefit claimed, check that the matching risk or limitation appears
**with comparable prominence**, close to the claim, and in plain language:

| Benefit claimed | Risk that must be balanced |
| --- | --- |
| Income, yield, or distributions | Not guaranteed; may include a return of capital; may be reduced or suspended |
| Diversification or low correlation | Does not ensure profit or protect against loss; correlation can rise in stressed markets |
| Downside protection, seniority, or collateral | Loss of principal is possible; collateral may lose value; enforcement may be costly or slow |
| Access to private markets or exclusive deals | Illiquidity, long lock-ups, limited transferability, and limited information |
| Growth or venture upside | High risk; most early-stage companies fail; possible total loss |
| Evergreen or periodic liquidity | Repurchases are limited and may be suspended; no public market |
| Tax advantages | Depends on individual circumstances; tax law can change; consult a tax adviser |
| Experienced team | Past experience does not guarantee future results; key-person risk |

A deck that puts every risk on a final "Disclosures" slide while the benefits
fill the body is usually not balanced. Flag it as **Required** at minimum, and
as a **Blocker** where the benefit claims are strong ("protect," "stable").

## Step 5: Visual and implied claims (Rule 206(4)-1(a)(3))

- **Charts:** truncated y-axes, inconsistent scales, cumulative charts with no
  drawdowns shown, and cherry-picked periods.
- **Logos:** portfolio-company logos imply that BIP picked winners. Check
  whether there are selection criteria, and whether the logos imply that the
  companies endorse BIP. Logos of media outlets ("as seen in") imply
  endorsement or a rating.
- **Images:** pictures of luxury or retirement scenes next to fund returns
  imply outcomes. Flag as **Recommended** unless they are paired with specific
  promises.
- **Proximity:** a statistic placed next to a fund name implies that the fund
  achieved it.

## Step 6: AI and technology claims ("AI washing")

The SEC has brought enforcement actions against advisers for false or
misleading statements about their use of artificial intelligence. BIP markets
"AI Strategies," so look closely at:

- Claims that AI or machine learning drives investment decisions. Is this true,
  is it substantiated, and how is it actually used?
- "Proprietary AI," "our algorithm predicts," "data-driven edge." Each needs a
  factual description of what the technology does and documentation in the
  substantiation file.
- **The difference between investing *in* AI companies (a thematic strategy)
  and using AI *to* invest (a process claim).** The material must not blur the
  two.
- Implied superiority: "AI removes human bias" or "AI-powered returns."

An unsubstantiated AI process claim is a **Blocker**.

## Step 7: ESG and impact claims

If the material makes sustainability, impact, or ESG claims, check that they
describe what is actually done, are consistent with Form ADV and fund
documents, and are not presented as a guaranteed outcome. Flag specific claims
("carbon neutral portfolio," "impact-verified") for substantiation.

## Step 8: Suggest compliant wording

For each finding about wording, give one or two alternatives that keep the
marketing intent where possible. Example:

| Original | Suggested alternative |
| --- | --- |
| "A proven strategy for consistent income" | "A strategy designed to seek current income. Distributions are not guaranteed." |
| "Protect your capital with senior secured loans" | "Invests primarily in senior secured loans, which have priority over other debt in repayment. Loss of principal is still possible." |
| "The leading venture firm in the Southeast" | "<specific, sourced fact, e.g., 'One of the most active venture investors in the Southeast by number of deals, according to <source>, <year>'>" |
| "Our AI picks the winners" | "<an accurate, specific description of how the technology supports the investment process, as documented>" |

Never draft replacement text for an approved-library disclosure. See
`bip-compliance-disclosures`.

## Output

Return findings in the format of
`bip-compliance-review/references/report-template.md`, and fill in the
"Substantiation needed" table.
