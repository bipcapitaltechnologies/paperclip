---
name: bip-invest-succession-signals
version: 2026.12
description: >
  Identifies succession and capital-need signals at BIP Capital RIA targets
  from public records: founder ownership concentration in Form ADV Schedule A,
  how long owners have held their stakes, years since registration, owner and
  adviser career length from IAPD and FINRA BrokerCheck, whether next-generation
  owners exist, and brochure and filing changes that suggest a transition.
  Uses career length as a labeled proxy and never infers or records personal
  age or other protected characteristics. Use for "succession," "founder-led,"
  "who might sell," "ready to transact," "aging ownership," or scoring the
  succession criterion. Load bip-invest-thesis-criteria first.
---

# BIP Capital: Succession and Capital-Need Signals

A founder-owned firm with no next-generation owners is the classic RIA seller.
This skill finds that pattern in public filings without making assumptions
about anyone's age, health, or personal life.

## Hard rule: no protected or personal data

- Never infer, estimate, or record a person's age, date of birth, health,
  family status, or other protected characteristics. Do not use graduation
  years, photos, or social media to estimate age.
- Use **career length** (years since first industry registration) as the
  proxy, and label it "Career length — proxy, not age."
- Record only business facts: ownership, titles, registration history,
  employment history, and firm filings.
- Do not look up or record information about clients or family members.

## 1. Signals and where to find them

| Signal | Source | How to read it |
| --- | --- | --- |
| Ownership concentration | Schedule A ownership codes | One individual at code D (50–75%) or E (75%+), or two founders together above 75% |
| Stake tenure | Schedule A "date title or status acquired" | Controlling owners who acquired their stake 20+ years ago and no ownership changes since |
| No next generation | Schedule A | No individual owners below the founders at code A–C, or no ownership added in the last 10 years |
| Firm age | IAPD registration date; Item 2 history | 20+ years since SEC or state registration |
| Owner career length | IAPD / BrokerCheck individual reports: earliest registration and exams passed | 30+ years since first registration — proxy only |
| Thin bench | Item 5.B(1) vs. owners | Few advisory staff beyond the owners; key-person risk too |
| Recent title changes | Schedule A changes between filings; Part 2B supplements | A new President or CCO who is not an owner can mean a transition is underway |
| Capital need | Item 1.F/Schedule D offices, 5.A hiring, brochure | Fast growth with founder-only ownership can mean the firm needs capital to keep growing or to buy out a partner |
| Partner exit | Schedule A owner removed; IAPD shows an owner left | A partial buyout may already be happening, often internally financed |
| Already transacting | Schedule A/B entity owner added; press release; ADV-W of a merging firm | **Automatic hold** if an announced deal exists |

## 2. Steps for one firm

1. Pull the current Schedule A and B and the Schedule A from the filings 3, 5,
   and 10 years ago (IAPD filing history or the historical data files).
2. Build an owner table: name, title, ownership code, control person,
   date acquired, CRD.
3. For each individual owner with a CRD, read their IAPD/BrokerCheck report
   for first registration date, current registrations, and employment
   history. Record career length in years.
4. Compare the owner tables across years: added owners, removed owners, code
   changes.
5. Read the Part 2A brochure Item 4 (Advisory Business) and the Part 2B
   brochure supplements for ownership or leadership language.
6. Assign the signal level (section 3).

Do not contact anyone and do not search personal social media.

## 3. Signal level and score

| Level | Description | Scorecard (succession or capital need, weight 10) |
| --- | --- | --- |
| **Strong** | Concentrated founder ownership (D/E), long stake tenure, no next-generation owners, career length 30+ years | 3 |
| **Moderate** | Two of the strong signals, or a recent partner exit | 2 |
| **Weak** | One signal, or next-generation owners exist but hold small stakes | 1 |
| **None** | Broad internal ownership with recent additions, or institutional owner | 0 |

Write `succession_signal` in the screen CSV as `strong`, `moderate`, `weak`,
or `none`.

## 4. Output

A **Succession** section in the `target-profile` document:

1. Owner table (current), with ownership codes and date acquired
2. Ownership changes over time
3. Career length of each owner, labeled as a proxy
4. Signal level and the evidence for it, each item cited
5. What it means for deal structure (for example, "founder may want liquidity
   now with a 3-year transition; next-generation advisers need equity to stay").
   The Financial DD Analyst uses this for structure, and the Ops & Compliance
   DD Analyst uses it for key-person risk.
