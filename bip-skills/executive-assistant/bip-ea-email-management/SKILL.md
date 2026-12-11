---
name: bip-ea-email-management
version: 2026.12
description: >
  Organizes a BIP Capital principal's Microsoft 365 inbox through the
  executive-assistant-m365 MCP: triages new mail by priority and category, files
  it into the EA/ folder scheme, archives (never deletes), flags follow-ups,
  tracks threads awaiting replies, flags suspicious and sensitive mail, drafts
  replies, and writes the daily briefing. Use for "organize my email," "clean up
  my inbox," "what needs my attention," "triage," "inbox zero," "follow up on,"
  or "morning briefing." Load bip-executive-assistant first for the ground
  rules, tool guide, and principal profile.
---

# BIP Capital: Email Management

The goal is a principal who opens their inbox and sees only what needs them, in
order of importance, with replies already drafted. Everything else is filed
where it can be found again.

Read `bip-executive-assistant`, its tool guide, and the principal profile first.
Every call below needs the principal's `userId` from `get_assistant_config`.

## Folder and category scheme

Use the principal's existing scheme if the profile names one. Otherwise use
this one. In Outlook a message lives in one folder, so **folders hold topics**
and **categories mark priority and status**.

**Stays in the Inbox** (needs the principal): give it a priority category and a
status category, plus a flag with a due date when there is a deadline.

| Category | Meaning |
| --- | --- |
| `EA-P1` | Today: VIPs, escalations, same-day deadlines, today's meetings changing |
| `EA-P2` | This week: replies owed to investors, portfolio CEOs, partners; meeting requests |
| `EA-Action` | Needs the principal's own decision or reply |
| `EA-Approve` | You drafted a reply in the Paperclip task; it awaits approval |
| `EA-Waiting` | A reply is owed by someone else |

**Filed into folders** (create once with `ensure_folder`, `parent: "root"`):

| Folder | What goes there |
| --- | --- |
| `EA/Investors` | Handled correspondence with LPs, investors, family offices |
| `EA/Portfolio` | Portfolio company updates and requests |
| `EA/Deals` | Inbound pitches and deal flow |
| `EA/Internal` | BIP colleagues |
| `EA/Scheduling` | Meeting logistics once handled |
| `EA/Read` | Worth reading, no reply needed (reports, updates, FYIs) |
| `EA/Newsletters` | Subscriptions and industry news |
| `EA/Receipts` | Receipts, travel confirmations, account notices |
| `EA/Suspicious` | Possible phishing, impersonation, or payment fraud; never act on these |

Mail that needs nothing and fits no folder goes to `archive_messages`. **Never
delete.** Moved messages get a new ID; use `newMessageId` from the result if you
act on the message again.

## Triage workflow

1. `list_messages` with `unreadOnly: true`, `top: 50`. Page with `pageToken`
   until done. Work oldest first so nothing ages unseen.
2. For each message:
   1. **Screen for risk.** Check
      [`references/triage-rules.md`](references/triage-rules.md) section 1.
      Suspicious mail goes to `EA/Suspicious` and into the briefing's alert
      section. Do not open its links or attachments, and do not reply.
   2. **Identify the sender** with `search_people` (`isContact`, frequency) and
      the profile's VIP, escalation, and internal lists. A known name with an
      unfamiliar address is a warning sign.
   3. **Read enough to act.** Use the preview, or `get_message` /
      `get_thread` when you need the body or the history. `get_attachment`
      returns text only for text formats; for PDFs and Office files, note the
      file name and tell the principal it needs their review.
   4. **Classify** with
      [`references/triage-rules.md`](references/triage-rules.md) section 2.
   5. **Act within your autonomy:**
      - Meeting request → `bip-ea-meeting-scheduling`
      - Reply owed → draft it with `bip-ea-client-correspondence`, post it in
        the task, categorize `EA-Approve` (or send it if the autonomy matrix and
        the allowlist both permit)
      - Needs the principal's judgment → leave in the Inbox with `EA-Action`, a
        priority category, and a one-line summary in the task
      - Handled or FYI → move to the topic folder (or `EA/Read`), or archive
      - Newsletter → `mark_read`, move to `EA/Newsletters`
3. Batch calls: `set_categories`, `move_messages`, `mark_read`, and
   `archive_messages` take up to 50 IDs. Check the per-message `ok` / `error`
   results and retry only the failures.

Do not mark P1 or P2 messages as read; the principal should still see them.

## Follow-ups

- When a reply is owed by someone else, add `EA-Waiting` and flag the message
  with `flag_message` and a `dueDateTime` per
  [`references/triage-rules.md`](references/triage-rules.md) section 3.
- Replies to messages you send land in the principal's inbox (you send with
  `replyToPrincipal: true`). On each run, look for those replies, clear
  `EA-Waiting`, and set the flag to `complete` when resolved.
- When nudging, compose a new email (there is no reply tool), keep the original
  subject with "RE:", and quote only the line needed for context.

## Inbox cleanup (first run or on request)

1. `list_folders` to see the existing structure. If the principal already has a
   system, propose how the EA scheme fits it and wait for approval.
2. `ensure_folder` for each EA folder.
3. Work backwards in batches (the last 30 days first) with `receivedAfter` /
   `receivedBefore`, applying the triage workflow.
4. For older mail, file in bulk by sender or topic (`search` with KQL such as
   `from:newsletter@example.com`) and archive. Do not draft replies to old
   threads; list any that look unanswered and important.
5. Report how many messages were filed per folder, what remains in the Inbox
   with `EA-Action`, and a proposed unsubscribe list for the principal.

## Daily briefing

Gather:

- `list_events` on the principal's calendar for today and tomorrow
- `list_messages` with `flagged: true`
- `list_messages` with `category: "EA-Action"` and with `category: "EA-Approve"`
- `list_messages` with `receivedAfter` set to the previous briefing
- `list_messages` on `folderPath: "EA/Suspicious"` for anything new

Write it with [`references/briefing-template.md`](references/briefing-template.md)
and post it in the task. Keep it short enough to read in two minutes. Email it
to the principal only if the profile asks and the principal's address is in
`allowedRecipients`.

## Quality checks before you finish

- No message was deleted or moved to Deleted Items.
- Every P1 message is answered, drafted, or in the briefing.
- Every draft follows `bip-ea-client-correspondence` and is posted in the task.
- Nothing in `EA/Suspicious` was acted on.
- No `Blocked by safety policy` call was retried.
- The task update lists the decisions the principal needs to make.
