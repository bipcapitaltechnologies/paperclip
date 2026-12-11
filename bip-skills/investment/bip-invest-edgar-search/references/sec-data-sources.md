# Public Regulatory Data Sources for RIA Research

All sources here are public. Verify URLs before relying on them; agencies move
pages. Requests to SEC hosts must follow the fair-access rules at the bottom.

## Adviser registration (primary source for RIAs)

| Source | URL / endpoint | Use |
| --- | --- | --- |
| IAPD firm search | `https://adviserinfo.sec.gov/` → Firm | Firm summary, CRD, SEC file number, registration status, current Form ADV |
| IAPD firm page | `https://adviserinfo.sec.gov/firm/summary/<CRD>` | Links to Part 1A PDF, brochures, CRS |
| Form ADV Part 1A PDF | linked from the IAPD firm page ("View Form ADV") | Every Part 1A item and schedule |
| Form ADV Part 2A/2B brochures | IAPD firm page → Part 2 brochures; also `https://files.adviserinfo.sec.gov/` | Fees, services, conflicts, disciplinary, custody |
| Form CRS | IAPD firm page; also often on the firm's site | Relationship summary, fees, conflicts, disciplinary yes/no |
| IAPD individual search | `https://adviserinfo.sec.gov/` → Individual | Investment adviser representative (IAR) registrations, employment history, disclosures |
| SEC adviser data files | `https://www.sec.gov/data-research/sec-markets-data/information-about-registered-investment-advisers-exempt-reporting-advisers` (monthly) | Bulk Part 1A fields for every SEC RIA and exempt reporting adviser; the screening universe and trend history |
| Form ADV bulk downloads (IAPD) | IAPD "Investment Adviser Data" / compilation reports | Full-history ADV data including Schedule D for bulk analysis |

## EDGAR

| Source | URL / endpoint | Use |
| --- | --- | --- |
| EDGAR company search | `https://www.sec.gov/edgar/search/` and `https://www.sec.gov/cgi-bin/browse-edgar?company=<name>&type=&dateb=&owner=include&count=40` | Find a CIK by name |
| Company tickers / CIK map | `https://www.sec.gov/files/company_tickers.json` | CIK lookup for public companies only |
| Submissions API | `https://data.sec.gov/submissions/CIK##########.json` | Every filing for a CIK: form, date, accession number |
| Company facts (XBRL) | `https://data.sec.gov/api/xbrl/companyfacts/CIK##########.json` | Financial facts for public acquirers and consolidators |
| Company concept | `https://data.sec.gov/api/xbrl/companyconcept/CIK##########/us-gaap/<Tag>.json` | One financial line over time |
| Full-text search | `https://efts.sec.gov/LATEST/search-index?q="<phrase>"&forms=<forms>&dateRange=custom&startdt=YYYY-MM-DD&enddt=YYYY-MM-DD` (UI: `https://efts.sec.gov/LATEST/search-index` via `https://www.sec.gov/edgar/search/`) | Name mentions in 8-K, 10-K, exhibits, Form D since 2001 |
| Filing archive | `https://www.sec.gov/Archives/edgar/data/<CIK>/<accession-no-dashes>/` | Filing documents and exhibits |
| Form 13F | form type `13F-HR`; information table XML in the filing; quarterly 13F data sets at `https://www.sec.gov/data-research/sec-markets-data/form-13f-data-sets` | Equity holdings of firms with $100M+ in 13(f) securities |
| Form D | form type `D`; quarterly Form D data sets at `https://www.sec.gov/data-research/sec-markets-data/form-d-data-sets` | Private fund offerings and related persons |
| 8-K / 10-K / 10-Q / DEF 14A | form types in submissions | Public acquirers' deal announcements, segment data, risk factors |

**Coverage note.** Most RIAs file nothing on EDGAR. Expect EDGAR results only
for 13F filers, private fund sponsors (Form D), firms with public parents, and
firms named in public companies' filings.

## Enforcement and disciplinary

| Source | URL | Use |
| --- | --- | --- |
| SEC litigation releases | `https://www.sec.gov/enforcement-litigation/litigation-releases` | Civil actions in federal court |
| SEC administrative proceedings | `https://www.sec.gov/enforcement-litigation/administrative-proceedings` | Settled and litigated APs, including RIA cases |
| SEC Action Lookup – Individuals (SALI) | `https://www.sec.gov/litigations/sec-action-look-up` | Individuals named in SEC actions |
| SEC trading suspensions / Risk alerts | sec.gov Enforcement and Examinations pages | Context on exam priorities (risk alerts are not firm-specific) |
| FINRA BrokerCheck | `https://brokercheck.finra.org/` | Registered representatives and broker-dealers: disclosures, customer complaints, terminations |
| FINRA disciplinary actions | `https://www.finra.org/rules-guidance/oversight-enforcement/finra-disciplinary-actions` | FINRA actions against BD affiliates and reps |
| State securities regulators | via NASAA `https://www.nasaa.org/contact-your-regulator/` | State-registered advisers (generally under $100M AUM), state actions |
| Federal court records | PACER `https://pacer.uscourts.gov/` (fees apply; CIO approval) | Litigation detail |

## Identifier mapping

- **CRD**: FINRA-issued, used by IAPD and BrokerCheck for firms and
  individuals. The main key for RIA research.
- **SEC file number**: `801-` for SEC-registered advisers, `802-` for exempt
  reporting advisers. Shown in ADV Item 1 and on IAPD.
- **CIK**: EDGAR's key. An RIA has one only if it has filed on EDGAR (13F,
  Form D, etc.).
- No official crosswalk exists between CRD and CIK. Match on legal name plus
  address, confirm with a filing that ties them, and record the confidence.

## SEC fair-access rules

- Send a descriptive User-Agent with a contact email on every automated
  request. Use the thesis profile's `sec_user_agent`. Never invent one.
- Maximum 10 requests per second per client across all SEC hosts.
- Back off on HTTP 403 or 429. Prefer bulk data sets for multi-firm work.
- Policy: `https://www.sec.gov/os/accessing-edgar-data`
