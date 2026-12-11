# BIP Capital: Compliance Firm Profile

**Owner:** Chief Compliance Officer
**Last reviewed:** TODO (date the CCO confirms this file)
**Pre-filled:** 2026-12-10 from public sources only (listed in section 10).
The CCO must confirm every pre-filled fact before the skills rely on it.

**Scope:** this profile covers **BIP Capital, LLC** (SEC CIK 1953365; CRD
292983) and the funds it advises. Other advisers in the BIP family are out of
scope. If a piece of material is issued by or about another adviser, the review
must say the profile does not cover it and raise an open question.

All seven compliance skills read this file. Each remaining `TODO` is a fact
that changes which rules apply. The skills report unresolved `TODO`s as open
questions rather than guessing. Do not record secrets or client information
here.

## 1. Entity and registration

| Item | Value | Source |
| --- | --- | --- |
| Legal name | BIP Capital, LLC (Delaware LLC, formed January 2018) | Form ADV Item 1.A; Part 2A Item 4 |
| Names used in business | **BIP Capital**; **BIP Ventures** (since June 2023, used for the venture capital business); formerly **Panoramic Ventures** (2021–2023) | ADV Part 2A Item 4; IAPD "other names"; website Disclosures page |
| SEC registration | Registered investment adviser, effective 4/2/2018. SEC file number 801-112753. | IAPD |
| CRD number | 292983 | IAPD |
| SEC CIK | 1953365 | EDGAR |
| State notice filing | Georgia (since 3/30/2023) | IAPD |
| FINRA member broker-dealer? | **No.** Form ADV Item 5.B.(2) reports 0 employees who are registered representatives of a broker-dealer. BIP Capital, LLC has no broker-dealer registration. | Form ADV (3/25/2026) |
| Dual registrants on staff | None reported (Item 5.B.(2) = 0) | Form ADV |
| Principal office | 3575 Piedmont Rd NE, Building 15, Suite 730, Atlanta, GA 30305 | Form ADV. The website footer says Suite **700**; confirm which is correct (see section 11). |
| Ownership | Wholly owned by Buffco, LLC, which is wholly owned by Mark Buffington. Mark Buffington is sole manager. | ADV Part 2A Item 4 |
| Chief Compliance Officer | Todd Knudsen (also CFO) | BDC Form 10-K for FY2025 |
| Latest Form ADV | Annual amendment filed 3/25/2026; Part 2A "2025 Brochure" filed 3/25/2026 | IAPD |
| Regulatory AUM | $1,290,663,290 discretionary, 62 accounts | Form ADV Item 5.F |
| Clients | 61 private funds (about $1.13B) and 1 BDC (about $164M). These are our reading of Item 5.D; the amounts and counts fall in misaligned columns in the PDF. | Form ADV Item 5.D |
| Employees | About 50, of whom about 10 perform investment advisory functions | Form ADV Item 5.A–B |

**Required name usage on marketing:** TODO. Choose between "BIP Capital,"
"BIP Ventures," or "BIP Capital, LLC (d/b/a BIP Ventures)," and give the exact
form. Because BIP Ventures is a d/b/a of BIP Capital, LLC, material branded
"BIP Ventures" is issued by this adviser and is in scope.

### Related registered advisers (named in Form ADV and Part 2A)

These are related persons of BIP Capital, LLC. Their own marketing is out of
scope for this profile, but each relationship creates conflicts that BIP
Capital, LLC marketing may need to disclose.

| Related person | Type | Relationship | Marketing relevance |
| --- | --- | --- | --- |
| BIP Wealth, LLC (formerly Buckhead Investment Partners) | Registered investment adviser | Mark Buffington is a principal owner | BIP Wealth may recommend BIP Capital funds to its clients. Part 2A Item 10 discloses this conflict. Material that BIP Wealth gives to its clients about BIP Capital funds raises a conflicts question for the principal. |
| BIP Capital Management Services, LLC | Registered investment adviser | Mr. Buffington and others own interests in it and provide services to it | Manages other pooled vehicles. Its track record is "Prior BIP Entities" activity (see section 6). |

## 2. Distribution and placement agents

BIP Capital, LLC is not a broker-dealer, but its Form ADV (Schedule D, Section
7.B.1, Question 28) and the BDC's Form D name the following marketers. **FINRA
Rule 2210 applies to communications that the broker-dealer marketers use.**
The SEC Marketing Rule's promoter requirements apply to compensated marketers.

| Marketer | Type | Registration | Funds | Rule impact |
| --- | --- | --- | --- | --- |
| Frontier Securities (Richmond, VA) | FINRA broker-dealer | SEC 8-66972, CRD 136102 (active on BrokerCheck) | BIP Capital Mini Fund II/II-QP, III/III-QP, IIIB-QP; Venture Fund IV/IV-QP; Panoramic Annex Fund 4/4-QP; Panoramic Venture Fund 5 | FINRA 2210 for any material Frontier uses; Rule 5123 private placement filings are Frontier's obligation |
| FDX Capital LLC (New York, NY) | FINRA broker-dealer | SEC 8-65170, CRD 119302 (active on BrokerCheck) | Panoramic Venture Fund 5 | FINRA 2210 for any material FDX uses |
| Templum Markets LLC | FINRA broker-dealer | SEC 8-52169, CRD 102840 (active on BrokerCheck) | BIP Ventures Evergreen BDC (Form D sales-compensation recipient) | FINRA 2210 for any BDC material Templum uses |
| Invicta Advisors LLC (Oakmont, PA) | Registered investment adviser (not a broker-dealer) | SEC 801-114114, CRD 298868 | 2080 Media Equity XII-QP; Annex Fund 5-QP; Case Status Equity I; Rhyme Equity III-QP; ShiftMed Equity III-QP; Panoramic 2080 Media Equity XI-QP; Annex Fund 4B/4B-QP; ShiftMed Equity II-AI/II-QP | SEC Marketing Rule: compensated promoter. Needs a written agreement, a disqualification check, and testimonial/endorsement disclosures for any statements it makes. |

Form ADV Item 5.B.(6) reports **1** firm or person soliciting advisory clients.
Part 2A Item 14 says BIP may use compensated solicitors and placement agents,
paid as a percentage of accepted commitments, and that management fees are
generally reduced by those fees.

**Rule for the skills:** when material names one of the funds above, or is
headed to a placement agent, run `bip-compliance-finra-communications` and
treat its findings as requirements for the broker-dealer's use. The
broker-dealer's own registered principal approves the material and handles any
FINRA filing.

TODO (CCO):
- Who approves marketing on BIP's side before it goes to each placement agent?
- Does each placement agent pre-approve BIP-created pieces, or does BIP
  provide only offering documents?
- Is the Item 5.B.(6) count of 1 consistent with the Invicta arrangement and
  any others?

## 3. Offering status by fund

**Bottom line from Form D:**
- **Every private fund on BIP Capital, LLC's Form ADV that has a matching Form
  D relies on Rule 506(b).** That is 54 of the 61 private funds; the other 7
  (single-asset vehicles listed below) had no Form D we could match by name.
- **The only Rule 506(c) offering is BIP Ventures Evergreen BDC.**
- **Practical effect:** public channels (the website, social media, podcasts,
  webinars, press, and untargeted email) must not promote, or invite investment
  in, any specific private fund. The Evergreen BDC can be marketed publicly
  under 506(c), with accredited-investor verification.

### BIP Ventures Evergreen BDC

| Item | Value | Source |
| --- | --- | --- |
| Structure | Business development company. Elected BDC status via Form N-54A filed 8/23/2023 (file 814-01656). Exchange Act reporting company (Form 10, 10-K, 10-Q). Delaware. | EDGAR (CIK 1950572) |
| Adviser | BIP Capital, LLC, doing venture capital business as BIP Ventures | BDC 10-K |
| Offering | **Continuous, perpetual private offering under Rule 506(c)**. First sale 7/12/2023. No registered (N-2) prospectus. | Form D/A filed 10/20/2026; BDC 10-K |
| Eligibility | Accredited investors (Rule 501(a)) only; no non-accredited investors | BDC 10-K; Form D/A |
| Minimum investment | $10,000 | Form D/A |
| Raised to date | $146,737,940 from 1,503 investors | Form D/A |
| Placement agent | Templum Markets LLC (broker-dealer) | Form D/A |
| Price | Sold at net asset value per share (for example, $34.51 as of 1/2/2026) | BDC 10-K |
| Liquidity | Issuer tender offers (Schedule TO-I filings) rather than a public market | EDGAR |
| Co-investment relief | SEC exemptive order granted 7/23/2025 (812-15782) covering the BDC, BIP Capital, LLC, BIP Capital Management Services, and listed affiliated funds | EDGAR (APP ORDR) |

### Private funds on Form ADV (Schedule D 7.B.1, filed 3/25/2026)

Fund names generally pair an **"-AI"** vehicle (Investment Company Act section
3(c)(1), accredited investors) with a **"-QP"** vehicle (section 3(c)(7),
qualified purchasers). Form D confirms the 3(c)(1)/3(c)(7) split for each
pair.

| Family | Funds (Form ADV names) | Exemption |
| --- | --- | --- |
| Venture and mini funds | BIP Capital Mini Fund, Mini Fund II/II-QP, III/III-QP, IIIB/IIIB-QP; BIP Capital Venture Fund IV/IV-QP; Panoramic Venture Fund 5; BIP Ventures Acceleration Fund-AI/-QP | 506(b) |
| Annex funds | Panoramic Annex Fund 4/4-QP, 4B/4B-QP; BIP Ventures Annex Fund 5-AI/5-QP | 506(b) |
| Single-company vehicles (equity, convertible notes, debt) | 2080 Media (VII, X, XI-AI/QP, XII-AI/QP), ShiftMed, Mediafly, Rhyme, Case Status, Velocity, Proem, Wealth Alliance, EmpowHR, Huddle Equity II, ConnexPay Equity II-AI/QP, Trella Acquisition I/I-QP, UserIQ Equity II | 506(b) |
| No Form D matched by name | BIP Capital AchieveIt Series E-1; ConnexPay Convertible Note I; ConnexPay Equity I; Huddle Convertible Note; PAN Convertible Note; PAN Equity I; PAN Equity II | TODO: confirm the exemption and Form D status |

TODO (CCO):
- Which funds are **currently raising**? Marketing that names a fund that is
  raising is the highest-risk case.
- Confirm that no private fund is moving to 506(c).
- Confirm the eligibility standard per fund: accredited investor, qualified
  purchaser, or also "qualified client" for funds that pay carried interest.
  Part 2A describes carried interest, so qualified-client status
  (Rule 205-3) likely applies to investors in funds that pay it.

## 4. Audiences

Facts:
- The website says it is intended for "existing clients, prospective qualified
  investors, advisory firms, and the founders or managers of potential
  portfolio company investments."
- The website markets heavily to **independent advisory firms** ("For
  Advisors"). RIAs that use BIP material with their own clients make that
  material, in effect, investor-facing. If a broker-dealer is involved, FINRA
  treats it as a **retail** communication, not institutional.
- BDC investors are accredited investors, with a $10,000 minimum. Many are
  likely individual investors, not institutions.

TODO (CCO):
- Does BIP market directly to individual investors, or only through advisory
  firms and placement agents?
- Is any material for institutional investors only?

## 5. Approved disclosure library

- Location: TODO
- Owner: TODO
- Version or date: TODO
- Top-quartile DPI footnote and other performance footnotes: TODO (location of
  the exact approved text)

**Existing public disclosure text (not confirmed as library text):** the
website Disclosures page (bipcapital.com/disclosures) has sections on
corporate history and predecessors, risk of loss, forward-looking
statements, third-party information, third-party names and trademarks,
portfolio-company information, no offer or solicitation, conflicts of
interest, and privacy. If the CCO confirms these are approved, record them as
library entries. See section 11 for one wording problem.

## 6. Performance data and predecessor history

- **Predecessors:** the website says that activity before January 2018 belongs
  to "Prior BIP Entities" (including BIP Capital Management Services, LLC). It
  also says that references to multi-year history, total AUM, advisor
  relationships, client families served, or portfolio activity include Prior
  BIP Entities and Panoramic activity. **Any track record or "since" date before
  2018 is predecessor performance** under Rule 206(4)-1(d)(7). Route it through
  `bip-compliance-performance`, Step 6.
- **AUM claims:** marketing AUM that includes predecessor activity will differ
  from regulatory AUM ($1.29B at the last ADV). Every AUM figure needs its
  definition and as-of date.
- Source of record for performance figures: TODO
- Who calculates and signs off on performance: TODO
- Net-of-fee methodology document: TODO (Part 2A describes management fees and
  carried interest, so net figures must reflect both)
- Third-party benchmark and ranking providers used: TODO
- Are any providers paid, directly or indirectly, by BIP? TODO

## 7. Testimonials, endorsements, and promoters

- Compensated promoters: Invicta Advisors LLC (registered investment adviser)
  and the broker-dealer placement agents in section 2. Part 2A Item 14
  describes percentage-of-commitment fees.
- The website Disclosures page refers to "quotations provided by personnel of
  portfolio companies." Portfolio-company founders are not advisory clients, so
  their quotes are **endorsements** under Rule 206(4)-1(b).
- Promoter disqualification check process: TODO
- Written agreements on file for each compensated promoter: TODO
- Is investor-review or client-quote content used? TODO

## 8. Review and approval roles

| Role | Person or title |
| --- | --- |
| Chief Compliance Officer | Todd Knudsen (CCO and CFO, per the BDC 10-K). TODO: confirm. |
| FINRA registered principal | Not applicable to BIP Capital, LLC (not a broker-dealer). Each placement agent's own principal approves its use. |
| Outside counsel for securities-law questions | TODO (Alston & Bird LLP is counsel of record on the 2025 exemptive application; confirm whether the same firm handles marketing questions) |
| Marketing owner | TODO |

## 9. Recordkeeping and channels

**Websites and social accounts listed in Form ADV, Schedule D 1.I:**
- https://www.bipventures.vc/
- https://x.com/bipventures
- https://www.linkedin.com/company/bipventures/

See section 11: bipcapital.com is not on this list.

TODO (CCO):
- Where final approved materials are archived
- Where substantiation files are kept
- Archiving system for social media, email, and text messages
- Approved communication channels (anything else is off-channel)

## 10. Sources (retrieved 2026-12-10)

- SEC IAPD, BIP Capital, CRD 292983: registration, other names, notice
  filings, brochure list
- Form ADV Parts 1A and Schedule D, annual amendment filed 3/25/2026
- Form ADV Part 2A, "2025 Brochure," filed 3/25/2026
- EDGAR, BIP Capital, LLC (CIK 1953365): Form 40-APP and 40-APP/A filings
  (2022–2025)
- EDGAR, BIP Ventures Evergreen BDC (CIK 1950572): Form D/A (10/20/2026), Form
  10-K for FY2025 (3/19/2026), N-54A, and the exemptive order (7/23/2025)
- EDGAR Form D filings for the private funds on Form ADV Schedule D 7.B.1
- FINRA BrokerCheck: Frontier Securities, FDX Capital, Templum Markets,
  Invicta Advisors
- bipcapital.com home page and Disclosures page

## 11. Discrepancies found while pre-filling (for the CCO)

These are observations, not legal conclusions.

1. **Website not listed on Form ADV.** Schedule D 1.I lists bipventures.vc and
   the @bipventures X and LinkedIn accounts. It does not list bipcapital.com or
   any BIP Capital social account. The bipcapital.com footer links to LinkedIn.
   Check whether Item 1.I needs an amendment.
2. **"Prospectus" wording on the website.** The Disclosures page says
   investments in BDCs "are subject to additional risks described in the
   applicable prospectus." The Evergreen BDC is offered privately under Rule
   506(c) and has no prospectus. Consider "the applicable offering documents."
3. **Suite number.** Form ADV and EDGAR say Suite 730. The website footer says
   Suite 700.
4. **Rule 506(b) funds and the public website.** Every private fund on Form ADV
   relies on 506(b). Confirm that no public page (strategy pages,
   "Invest with us," insights, webinars) names or invites investment in a
   specific private fund. Pages about the Evergreen BDC (506(c)) should carry
   accredited-investor verification language.
