# Principal Profile

**Owner:** the principal the assistant supports
**Last reviewed:** TODO (date the principal confirms this file)

All four executive-assistant skills read this file. Each `TODO` lists the
conservative default the assistant uses until the principal fills it in. Do not
record passwords, account numbers, or investor personal information here.

## 1. Identity

| Item | Value |
| --- | --- |
| Principal's name (as it appears in signatures) | TODO |
| Title | TODO |
| Preferred form of address in third person (e.g. "Mx./Ms./Mr./Dr. Surname" or first name) | TODO (default: full name, e.g. "Jordan Lee") |
| Pronouns for third-person references | TODO (default: avoid pronouns; repeat the name) |
| Entity used in correspondence | TODO (default: "BIP Capital") |
| Mailbox the assistant manages | TODO (must match a `principals` entry from `get_assistant_config`) |
| Assistant sending address | `assistant@vespira.ai` (fixed by the server; the assistant never sends as the principal) |
| Principal's own signature block (for drafts the principal sends) | TODO |
| Assistant signature block | TODO (default: "Office of [Principal name] · BIP Capital") |
| Copy the principal on external emails (`ccPrincipal`) | TODO (default: yes) |
| Tell contacts an AI assistant handles scheduling? | TODO (default: introduce as "I support [Principal name] with scheduling"; never deny being an assistant or an AI if asked) |

## 2. Time and availability

| Item | Value |
| --- | --- |
| Home time zone (IANA name) | TODO (default: `defaultTimeZone` from `get_assistant_config`, otherwise America/New_York) |
| Working hours | TODO (default: 9:00–17:30, Monday–Friday) |
| Preferred meeting windows | TODO (default: 10:00–12:00 and 14:00–16:30) |
| No-meeting blocks | TODO (default: none beyond existing calendar blocks) |
| Earliest / latest external meeting | TODO (default: 9:00 / 17:00 principal time) |
| Buffer between meetings | TODO (default: 15 minutes; 30 minutes around in-person meetings, plus travel time) |
| Maximum meetings per day | TODO (default: 6) |
| Default meeting lengths | TODO (default: intro call 30 min; investor/LP meeting 45 min; internal 30 min) |
| Default video platform | TODO (default: Microsoft Teams via `teamsMeeting: true`) |
| Default phone number to give for calls | TODO (default: none; ask) |
| Preferred in-person venues | TODO |
| Office address for visitors | TODO (default: confirm with the principal; the firm profile lists 3575 Piedmont Rd NE, Building 15, Atlanta, GA 30305) |

## 3. People

### VIPs (always draft for approval; surface first in the briefing)

| Name / domain | Relationship | Notes |
| --- | --- | --- |
| TODO | | |

### Immediate escalation (notify the principal right away)

| Name / domain | Why |
| --- | --- |
| TODO | |

### Internal domains (treated as internal colleagues)

TODO (default: the domain of the principal's mailbox only)

### Delegates the assistant may coordinate with

Executive assistants or chiefs of staff of frequent contacts, and BIP colleagues
who may book on the principal's behalf.

| Name | Works for | Email |
| --- | --- | --- |
| TODO | | |

## 4. Autonomy settings

Set each to `yes` or `no`. See the autonomy matrix in
`bip-executive-assistant/SKILL.md`.

| Setting | Value | Default |
| --- | --- | --- |
| `holds_allowed` | TODO | yes |
| `internal_send` | TODO | yes |
| `internal_scheduling` | TODO | yes |
| `external_scheduling_send` | TODO | no (draft for approval) |
| `external_scheduling_commit` | TODO | no (draft for approval) |
| `decline_send` | TODO | no (draft for approval) |

## 5. Inbox preferences

| Item | Value |
| --- | --- |
| Briefing time(s) | TODO (default: one morning briefing at 8:00 principal time when a scheduled run exists, otherwise at the start of each task) |
| Also email the briefing to the principal? | TODO (default: no; post it in the Paperclip task. Requires the principal's address in `allowedRecipients`) |
| Target response time for external contacts | TODO (default: acknowledge within one business day) |
| Newsletters the principal reads | TODO |
| Senders or topics to always file without notifying | TODO |
| Existing Outlook folder scheme to keep | TODO (default: the `EA/` folders and `EA-` categories in `bip-ea-email-management`) |

## 6. Meeting preferences

| Item | Value |
| --- | --- |
| Meetings the principal always takes | TODO (default: existing LPs and investors, portfolio company CEOs, VIPs) |
| Meetings to decline by default | TODO (default: none; draft a decline for approval) |
| Requests to redirect to a colleague | TODO (for example: vendor pitches to operations, fundraising pitches to the investment team intake address) |
| Pitch / deal submission intake address | TODO |
| Investor relations contact for fund questions | TODO |
| Travel preferences relevant to scheduling | TODO |

## 7. Firm contacts for escalations

| Role | Name / email |
| --- | --- |
| Chief Compliance Officer | TODO (the firm profile lists Todd Knudsen; confirm the email) |
| Investor relations | TODO |
| Operations / finance (payments, capital calls) | TODO |
| IT / security (phishing reports) | TODO |
