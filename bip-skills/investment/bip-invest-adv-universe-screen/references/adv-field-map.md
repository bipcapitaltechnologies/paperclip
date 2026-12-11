# Form ADV Part 1A Field Map for Screens

Column headers in the SEC bulk files follow the Form ADV item numbers but vary
between file vintages (spacing, parentheses, and suffixes change). Use this
table to find the right column, then confirm against the header row of the file
you downloaded. Record any column you could not match.

## Identity and registration

| Screen field | Form ADV item | Notes |
| --- | --- | --- |
| `firm_legal_name` | 1.A | |
| `firm_business_name` | 1.B | Primary business name |
| `sec_number` | 1.D | 801-xxxxx for registered advisers |
| `crd` | 1.E | Firm CRD number; the key across all sources |
| `main_office_*` | 1.F | Principal office address. Other offices are in Schedule D, Section 1.F |
| `website` | 1.I / Schedule D 1.I | |
| `registration_type` | 2.A | Basis for SEC registration (for example, 2.A(1) large adviser, $100M+) |
| `latest_filing_date` | Filing metadata | Use to drop stale or withdrawn firms |

## Size, clients, and fees (Item 5)

| Screen field | Form ADV item | Notes |
| --- | --- | --- |
| `employees_total` | 5.A | Approximate total employees, including clerical |
| `advisory_employees` | 5.B(1) | Employees performing investment advisory functions |
| `bd_reps` | 5.B(2) | Employees who are registered reps of a broker-dealer |
| `clients_total` | 5.C(1) | Approximate number of clients in the last fiscal year; may be a range |
| `client_types_*` | 5.D(a)–(n) | Per type: number of clients and RAUM. (a) individuals other than HNW, (b) high-net-worth individuals, then banks, investment companies, pooled vehicles, pension plans, charities, government, other advisers, insurance companies, sovereign funds, corporations, other |
| `fee_pct_aum` | 5.E(1) | Percentage of assets under management |
| `fee_hourly` | 5.E(2) | |
| `fee_subscription` | 5.E(3) | |
| `fee_fixed` | 5.E(4) | Fixed fees other than subscription |
| `fee_commissions` | 5.E(5) | |
| `fee_performance` | 5.E(6) | |
| `fee_other` | 5.E(7) | |
| `raum_discretionary` | 5.F(2)(a) | Dollars |
| `raum_nondiscretionary` | 5.F(2)(b) | Dollars |
| `raum_total` | 5.F(2)(c) | Dollars; the screen's primary size field |
| `accounts_discretionary` | 5.F(2)(d) | |
| `accounts_nondiscretionary` | 5.F(2)(e) | |
| `accounts_total` | 5.F(2)(f) | |
| `services_*` | 5.G | Types of advisory services (financial planning, portfolio management for individuals, pension consulting, and so on) |
| `planning_clients` | 5.H | Number of clients receiving financial planning |
| `wrap_program` | 5.I | Sponsor or portfolio manager of a wrap fee program |
| `custodians` | Schedule D, Section 5.K(3) | Custodians holding at least 10% of separately managed account RAUM. Use for the tech-stack and integration read |

## Affiliations, custody, control, disclosures

| Screen field | Form ADV item | Notes |
| --- | --- | --- |
| `other_business_*` | 6.A, 6.B | Other business activities (broker-dealer, insurance agent, CPA firm, and so on) |
| `affiliations_*` | 7.A | Related persons in the financial industry. Details in Schedule D 7.A |
| `private_funds` | 7.B | Advises private funds. Details in Schedule D 7.B |
| `client_transactions_*` | 8 | Principal trades, soft dollars, referral compensation |
| `custody_*` | 9.A–9.F | Custody of client cash or securities, related-person custody, surprise exam |
| `control_persons` | 10.A | Any person not named in Schedule A or B who controls the firm |
| `item11_*` | 11, 11.A–11.H | Disclosure questions. Any "Yes" sets `item11_any_yes`. Details are in the DRPs |

## Schedules A and B (ownership)

These are often separate tables in the bulk data, or only on the IAPD filing.

| Field | Meaning |
| --- | --- |
| Owner name, type (individual or entity), title or status | |
| Date title or status acquired | MM/YYYY. Used for succession signals |
| Ownership code | NA < 5%, A 5% to < 10%, B 10% to < 25%, C 25% to < 50%, D 50% to < 75%, E 75% or more |
| Control person | Y/N |
| Public reporting company | Y/N (Schedule A/B) |
| CRD of owner | When the owner is registered |

Schedule B lists indirect owners: the owners of the entities in Schedule A.
An entity owner with code D or E in Schedule A or B usually means a parent,
consolidator, or PE fund controls the firm. Confirm with
`bip-invest-ownership-structure`.
