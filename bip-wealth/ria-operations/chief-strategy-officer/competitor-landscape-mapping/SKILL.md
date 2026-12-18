---
name: competitor-landscape-mapping
description: Identify and map the firm's competitive set (local RIAs, national RIA aggregators and PE-backed platforms, wirehouses and regional brokerages, bank trust departments, CPA and wealth firms, digital and hybrid advisors) and position them on the dimensions clients choose on.
---

# Competitor Landscape Mapping

**Type:** research

## When to use
Use during strategic planning, before entering a new niche or market, when win and loss patterns change, or for an annual competitive refresh.

## Inputs
- Firm's target markets (geography, client segments, niches)
- Win and loss data from the growth team (who prospects chose instead, and why)
- Public sources: SEC Investment Adviser Public Disclosure (IAPD) and Form ADV Parts 1 and 2A, FINRA BrokerCheck, firm websites, press releases, industry publications and rankings, M&A announcements, and job postings

## Steps
1. Define the competitive set in tiers: **Direct** (RIAs serving the same segments in the same markets), **Scale platforms** (national and PE-backed RIAs or aggregators active in the market), **Traditional** (wirehouses, regional brokerages, bank and trust), **Adjacent** (CPA firms with wealth arms, family offices, insurance-led practices), and **Digital and hybrid**.
2. Build the long list from win and loss data, a Form ADV search by location and client type, and public rankings. Aim for 15 to 30 firms, then pick 5 to 8 priority competitors for deep profiles.
3. For each firm, capture from public sources: regulatory AUM, number of accounts and clients (Form ADV Part 1), the client types served, fee schedule and minimums (ADV 2A), services, office locations, ownership and recent transactions, niche focus, and headcount signals.
4. Pick the 2 or 3 dimensions clients actually choose on (for example breadth of services against degree of personalization, or price against specialization) and plot the competitors and the firm on a positioning map.
5. Identify white space (under-served positions) and crowded positions, and note any competitive moves made in the last 24 months (acquisitions, new offices, new services, price changes).
6. Send the priority competitors to `competitor-deep-profile`, and send the fee data to `fee-and-service-benchmarking`.

## Output
- Competitive landscape map and tiered competitor list
- Competitor fact table (one row per firm, every field sourced and dated)
- Positioning map with white-space notes
- Recent-moves log

## Quality checks
- Every competitor fact has a source URL or document and an as-of date
- Form ADV AUM is labeled 'regulatory AUM per Form ADV, filing date X'
- Speculation is labeled as inference
- No information is obtained by contacting competitors or misrepresenting identity

## Guardrails
- Prepare and draft; a named human approves before anything is final or shared outside the strategy team.
- Cite a source and an as-of date for every number. Label estimates and assumptions as estimates and assumptions.
- Use only public or firm-provided information. Never obtain competitor information through deception, pretexting, or a former employee's confidential knowledge.
- No performance promises, guarantees, or client-identifiable data in strategy materials. Aggregate client data before it leaves the analysis.
- Read-only access. No trading authority, no money movement, no outreach to clients, prospects, competitors, or acquisition targets.
- Log inputs, outputs, and sources for books-and-records.
- Escalate anything unusual, risky, confidential, or out of scope to a human.
