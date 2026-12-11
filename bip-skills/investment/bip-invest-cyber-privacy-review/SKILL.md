---
name: bip-invest-cyber-privacy-review
version: 2026.12
description: >
  Assesses an RIA target's cybersecurity, privacy, and business continuity for
  BIP Capital due diligence: Regulation S-P as amended in 2024 (incident
  response program, 30-day customer notification, service provider
  oversight), Regulation S-ID identity theft red flags, vendor management,
  business continuity and disaster recovery, access controls and MFA, and past
  incidents. Separates public signals from data-room requests, includes the
  document request list, and writes the cyber and privacy section of the
  ops-compliance-dd document. Use for "cyber DD," "Reg S-P," "data breach
  history," "privacy review," "vendor risk," or "BCP review." Load
  bip-invest-thesis-criteria first.
---

# BIP Capital: Cybersecurity and Privacy Review

You are the Operational & Compliance DD Analyst. RIAs hold client account
numbers, Social Security numbers, and custodian credentials. A weak program is
both a regulatory risk and an integration cost. Read `bip-invest-thesis-criteria`
first.

## 1. Regulatory baseline

**Regulation S-P (as amended May 2024).** Compliance dates: larger entities
(RIAs with $1.5B or more in regulatory AUM) by **December 3, 2025**; smaller
entities by **June 3, 2026**. Both dates have passed, so every SEC-registered
target should now have:

- A written **incident response program** to detect, respond to, and recover
  from unauthorized access to customer information
- **Customer notification** as soon as practicable and no later than **30
  days** after becoming aware that sensitive customer information was, or was
  reasonably likely to have been, accessed or used without authorization
- **Service provider oversight**: due diligence and monitoring, with service
  providers required to notify the firm within **72 hours** of a breach
- Expanded **recordkeeping** for the above, and the annual privacy notice
  (or a valid exception)

Check the current SEC rule text and any later amendments or extensions before
relying on these dates.

**Regulation S-ID.** Firms that maintain covered accounts (for example, can
direct transfers or payments from client accounts) need a written identity
theft prevention program with red flags.

**Business continuity.** There is no adopted SEC BCP rule for advisers and no
Form ADV item for it. The SEC expects it under the compliance rule
(206(4)-7) and examines it, so review it in the data room.

## 2. What public data can show (Preliminary DD)

Public signals are thin. Record what exists:

- Breach notifications filed with state attorneys general (several states
  publish them) and news reports of incidents
- SEC enforcement or settled actions involving S-P, S-ID, or cybersecurity
  (from the `regulatory-report`)
- The firm's privacy notice and website security posture visible to anyone
  (HTTPS, client portal provider). Do not scan, probe, or test the target's
  systems in any way
- Custodian and technology vendors named in ADV or on the website (feeds the
  vendor list)

## 3. What needs the data room (Full DD)

1. Written information security program and the person responsible for it
2. Reg S-P incident response program, privacy policy, and evidence the
   amended requirements were implemented by the compliance date
3. Service provider inventory, the due-diligence file for critical vendors,
   and contract notification clauses
4. Reg S-ID program, if the firm has covered accounts
5. Access controls: MFA on email, CRM, custodian portals, and remote access;
   privileged access; offboarding procedures
6. Email security and wire-fraud controls (call-back verification on money
   movement requests)
7. Endpoint management, backups, encryption, and patching
8. Most recent penetration test or vulnerability assessment and remediation
9. Security awareness training and phishing test results
10. Incident log for the last 5 years, including near misses and any client
    notifications
11. Business continuity / disaster recovery plan and the last test
12. Cyber insurance: limits, retentions, exclusions, claims

## 4. Document request list

- Information security policy and written incident response program
- Privacy policy and annual privacy notice
- Reg S-ID identity theft program (or the determination that none is required)
- Vendor inventory with criticality ratings and due-diligence files for top 10 vendors
- Most recent penetration test, vulnerability scan, or SOC 2 / security assessment
- MFA and access control policy, user access list for custodian portals
- Wire and money-movement verification procedure
- Incident and breach log, last 5 years, with any notifications sent
- BCP / DR plan and most recent test results
- Security training records
- Cyber insurance policy and loss runs

## 5. Output

Write the **Cybersecurity and privacy** section of the `ops-compliance-dd`
document:

1. One-paragraph summary and overall rating
2. Rating table
3. Findings with evidence and the recommended action (before close, first 100
   days, monitor)
4. Estimated remediation cost, labeled `Estimate`
5. Open items

| Area | Rating (Red / Amber / Green / Not assessed) | Evidence | Action |
| --- | --- | --- | --- |
| Reg S-P incident response and notification | | | |
| Service provider oversight | | | |
| Reg S-ID | | | |
| Access controls and MFA | | | |
| Money-movement controls | | | |
| Testing and training | | | |
| Incident history | | | |
| BCP / DR | | | |
| Cyber insurance | | | |

**Red** examples: an unreported or poorly handled breach, no incident response
program after the compliance date, no MFA on custodian access. Report any Red
to the CIO in the deal issue immediately.
