---
name: bip-invest-edgar-search
version: 2026.12
description: >
  How the BIP Capital Regulatory & SEC Filings Analyst finds and pulls public
  regulatory records for RIA targets: identifying a firm across CRD, SEC
  801- file number, and EDGAR CIK; querying the SEC adviser data files and
  IAPD; using EDGAR APIs and full-text search for 13F, Form D, private fund,
  and public-acquirer filings; and following SEC fair-access rules. Use for
  "search EDGAR," "pull the filings," "find the CIK," "13F holdings," "Form D,"
  "full-text search," "look up the CRD," or any request to locate SEC records
  for a firm or person. Load bip-invest-thesis-criteria first.
---

# BIP Capital: EDGAR and SEC Record Search

This skill finds records. The other Regulatory skills interpret them:
`bip-invest-adv-deep-read` (Form ADV), `bip-invest-disciplinary-check`
(disclosures and enforcement), and `bip-invest-ownership-structure` (owners and
affiliates).

The full source list, URLs, and endpoints are in
[`references/sec-data-sources.md`](references/sec-data-sources.md).

## The key fact: RIAs live in IAPD, not EDGAR

Form ADV is filed through IARD and published on IAPD
(adviserinfo.sec.gov), not on EDGAR. Most RIAs have **no EDGAR filings at
all**. An RIA appears in EDGAR only if it (or an affiliate):

- files **Form 13F** (discretionary 13(f) securities of $100M or more),
- files **Form D** for a private fund it sponsors,
- files Schedule 13D/13G, Form N-PX, or fund filings, or
- is owned by or is a **public company** (10-K, 10-Q, 8-K, proxy).

So start every search in IAPD and the SEC adviser data files. Use EDGAR for
the items above and for public acquirers and consolidators.

## Step 1: Pin the identifiers

Record all three in the `regulatory-report` header. They are different
numbers and are not interchangeable.

| Identifier | Format | Issued by | Where to find it |
| --- | --- | --- | --- |
| **CRD** | 1–7 digits | FINRA (Central Registration Depository) | IAPD firm page; adviser data file |
| **SEC file number** | `801-#####` (SEC RIA), `802-` (exempt reporting adviser) | SEC | IAPD firm page; ADV Part 1A Item 1 |
| **CIK** | 10 digits, zero-padded | SEC EDGAR | EDGAR company search; only if the firm files on EDGAR |

There is no official CRD-to-CIK table. Match on legal name **and** address,
then confirm with evidence that ties them (for example, the same principal
names on the 13F signature block or Form D related persons as on ADV Schedule
A, or a private fund's Form D file number listed in ADV Schedule D 7.B). Note
that a 13F filer also has its own `028-` Form 13F file number, which is a
fourth, separate identifier. If the match is uncertain, say so.

## Step 2: Pull the adviser record (IAPD)

1. Firm summary and the current Form ADV Part 1A (PDF) from IAPD.
2. All current Part 2A brochures, Part 2B supplements if public, and Form CRS.
3. The SEC monthly adviser data file rows for this CRD (current month and the
   same month in each of the last three years) for trend data.
4. Hand these to `bip-invest-adv-deep-read`.

## Step 3: Search EDGAR

1. Look up the CIK by name. Check name variants (with and without "LLC,"
   "Wealth," "Advisors/Advisers," prior names from ADV Item 1.B and Schedule D).
2. Pull `submissions/CIK##########.json` and list every form type and date.
3. If 13F filer: pull the last 8 quarters of 13F-HR information tables. Record
   total reported value, position count, and top-10 concentration. 13F value
   is not AUM — it covers only 13(f) securities. Do not substitute it for ADV
   AUM.
4. If Form D filer: list each private fund offering, amount sold, and related
   persons. Cross-check against ADV Schedule D Section 7.B.
5. Full-text search (efts) for the firm's legal name and key principals in
   8-Ks, 10-Ks, and press-release exhibits. This finds acquisition
   announcements, minority stakes taken by consolidators, and litigation
   mentions.
6. If a public company owns or is acquiring the firm, see the MNPI rule in
   `bip-invest-thesis-criteria`: use only filed documents.

## Fair-access rules (mandatory)

- Every automated request to sec.gov, data.sec.gov, or efts.sec.gov sends the
  `sec_user_agent` value from the thesis profile as the User-Agent header. If
  it is `TODO`, stop and ask the CIO. Never invent a contact.
- Stay under 10 requests per second across all your requests. Pause and back
  off on HTTP 403 or 429.
- Prefer bulk files (monthly adviser data, EDGAR bulk submissions) over many
  single requests when screening more than a few firms.
- Cache what you download in the issue as attachments so others do not refetch.

## Output

Add a **Records found** section to the `regulatory-report` document:

- Identifiers (CRD, 801-, CIK or "no EDGAR filer")
- A table of every record pulled: source, form, filing date, URL, what it
  showed in one line
- Records you looked for and did not find (this is evidence too)
- Name variants searched
