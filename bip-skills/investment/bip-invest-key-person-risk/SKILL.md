---
name: bip-invest-key-person-risk
version: 2026.12
description: >
  Assesses key-person and succession risk at an RIA target for BIP Capital due
  diligence: which advisers generate the revenue and hold the client
  relationships, career stage from IAPD/BrokerCheck history, team depth and
  relationship overlap, non-solicit and non-compete coverage and state
  enforceability, retention and equity plans, the succession plan, and
  earnout alignment. Separates public data from data-room requests, includes
  the document request list, and writes the key-person section of the
  ops-compliance-dd document. Use for "key person risk," "who are the
  rainmakers," "adviser retention," "succession plan," "non-competes," or
  "will the advisers stay." Load bip-invest-thesis-criteria first.
---

# BIP Capital: Key-Person and Succession Risk

You are the Operational & Compliance DD Analyst. In an RIA acquisition, the
asset walks out the door every evening. This review asks how much revenue
depends on whom, and what keeps those people and their clients after closing.
Read `bip-invest-thesis-criteria` first. Coordinate with the Financial DD
Analyst, who owns the revenue and client numbers in `financial-dd`.

## 1. What public data can show (Preliminary DD)

| Question | Source |
| --- | --- |
| Who are the advisers and control persons | ADV Schedule A (direct owners and executive officers), Part 2B brochure supplements, IAPD individual records |
| Career stage | IAPD and BrokerCheck employment and registration history: first registration year, years in industry, prior firms |
| Ownership concentration | Schedule A ownership codes (A–E) |
| Adviser count and growth | ADV Item 5.B, compared over time (with the Sourcing Analyst's growth signals) |
| Recent departures | IAPD records for people who left the firm in the last 3 years and where they went |
| Disciplinary history of individuals | The `regulatory-report` |

**Career stage is a proxy, not an age.** IAPD does not publish birth dates.
Estimate career stage from the first registration year (for example, first
registered in 1990 suggests 35+ years in the industry). Always label this
`Estimate (career-length proxy)`. Do not search for personal data such as
birth dates, home addresses, or family members.

## 2. What needs the data room (Full DD)

1. **Revenue by adviser:** revenue and household count per adviser or team for
   the last 3 years, from `financial-dd` or the data room. Calculate the share
   of revenue held by the top 1, top 3, and top 5 people
2. **Relationship overlap:** for top households, how many staff the client
   knows (lead adviser only, or a team). Single-adviser relationships are the
   highest flight risk
3. **Agreements:** employment agreements, non-solicitation, non-competition,
   confidentiality, and garden-leave terms for every adviser and key
   operations person. Note the governing state; enforceability of
   non-competes varies a lot by state (some states ban them for most
   employees) and federal policy has been in flux. Flag the question for
   outside counsel rather than concluding enforceability yourself
4. **Protocol for Broker Recruiting:** whether the firm is a signatory (this
   affects what departing advisers can take)
5. **Compensation and equity:** compensation plans, existing equity or
   phantom equity, vesting, and what happens to them at change of control
6. **Succession plan:** a written plan for each owner, the named successors,
   and the transition timeline
7. **Operations key persons:** people who run billing, trading, or
   operations alone (see `bip-invest-tech-stack-review`)
8. **Retention history:** adviser and staff turnover, last 5 years, and why
   people left

## 3. Retention and earnout alignment

Recommend a retention structure for the CIO and the Financial DD Analyst:

- Who must sign new employment and restrictive covenant agreements as a
  condition to close
- Who should get equity rollover, retention bonuses, or earnout participation
- Whether the proposed earnout rewards the people who hold the relationships,
  or only the selling owners
- How long the founders' transition period should be, given the succession
  plan's state

## 4. Document request list

- Org chart with roles, tenure, and reporting lines
- Revenue and households by adviser / team, last 3 years
- Employment, non-solicit, non-compete, and confidentiality agreements for all advisers and key staff
- Compensation plans, bonus plans, and any equity or phantom equity documents
- Written succession plan(s) and any buy-sell agreements among owners
- Staff turnover list, last 5 years, with departure reasons
- Protocol for Broker Recruiting status
- Key-person life or disability insurance policies

## 5. Output

Write the **Key-person and succession** section of the `ops-compliance-dd`
document:

1. One-paragraph summary and overall rating
2. Key-person table: name, role, ownership %, career stage (labeled proxy),
   revenue share, households, covenants in place (Y/N), retention risk
   (High / Medium / Low)
3. Rating table
4. Recommended retention and closing conditions
5. Open items, including questions for outside counsel

| Area | Rating (Red / Amber / Green / Not assessed) | Evidence | Action |
| --- | --- | --- | --- |
| Revenue concentration in individuals | | | |
| Relationship overlap / team depth | | | |
| Restrictive covenants | | | |
| Succession plan | | | |
| Operations key persons | | | |
| Retention history | | | |
| Earnout and incentive alignment | | | |

**Red** examples: one person holds more than 40% of revenue with no
covenants, a founder near the end of their career with no successor, or
recent departures of advisers who took clients.

## 6. Overall ops-compliance-dd summary

This skill is the last of the four ops workstreams. When all four sections
are written, add a summary at the top of `ops-compliance-dd` with one
combined rating table (Compliance program, Cybersecurity and privacy,
Technology, Key-person and succession), every Red finding, and the proposed
conditions to close. Then set the child issue for review by the CIO.
