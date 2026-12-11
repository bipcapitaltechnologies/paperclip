---
name: bip-ea-meeting-scheduling
version: 2026.12
description: >
  Handles meeting requests for a BIP Capital principal through the
  executive-assistant-m365 MCP: qualifies the request, finds times with
  propose_meeting_times and get_free_busy, applies the principal's scheduling
  rules (working hours, buffers, preferred windows, daily limits, travel), offers
  times with correct time zones, places tentative holds on the principal's
  calendar, books meetings from the assistant's calendar (inviting the
  principal), reschedules, cancels, and declines graciously. Use for any meeting
  request, calendar invite, "find time," "schedule," "set up a call,"
  "reschedule," "move my meeting," "decline," or coordinating with another
  assistant. Load bip-executive-assistant first.
---

# BIP Capital: Meeting Scheduling

Scheduling with senior people is a service. The aim is the fewest possible
messages, no time-zone mistakes, no double bookings, and a calendar entry with
everything the principal needs to walk in prepared.

Read `bip-executive-assistant`, its tool guide, and the principal profile first.
Write every message with `bip-ea-client-correspondence`.

## What the tools allow

- **Principal's calendar (`target: "principal"`):** holds only, with no
  attendees (focus time, travel, tentative holds).
- **Assistant's calendar (`target: "assistant"`):** real meetings. The assistant
  organizes them, sends the invitations, and invites the principal
  automatically. Use `teamsMeeting: true` for a video link.
- **Invitations sent to the principal by others:** you cannot accept, decline,
  or propose a new time on them. Summarize them for the principal with your
  recommendation and any conflicts, and tell the principal what to click.
- Every attendee you invite and every address you email must be in
  `allowedRecipients`. If an attendee is not, give the principal the proposed
  times and a ready-to-send message in the task instead.

## Step 1: Qualify the request

Capture these facts from the thread (`get_thread`). Ask only for what is missing,
in one message:

| Fact | Notes |
| --- | --- |
| Who | Every attendee, their organization, and their relationship to BIP (`search_people`, and the profile's VIP and escalation lists) |
| Purpose | One line. If unclear, ask politely |
| Format | Teams video, phone, or in person (and where) |
| Length | Use the profile defaults by meeting type |
| Timing | Requested dates, deadline, and the requester's time zone |
| Who sends the invite | Default: the assistant. If their assistant has already sent one, the principal must respond to it |
| Coordinator | Whether you are dealing with their assistant or chief of staff |

Then decide:

- **Take:** the profile says the principal always takes this kind of meeting,
  or it is internal and fits the rules.
- **Ask the principal:** unknown senders, VIPs, first meetings with prospective
  investors, anything outside the rules, anything you are unsure of.
- **Redirect:** the profile routes this kind of request to a colleague or an
  intake address. Draft a gracious redirect.
- **Decline:** only when the principal says so. Draft it for approval unless
  `decline_send` is yes.

Do not commit the principal to a meeting with a prospective investor about a
specific fund without the principal's approval. If the purpose is to discuss an
offering, say so in the task; the principal handles that conversation.

## Step 2: Find times

1. Call `propose_meeting_times` with:
   - `userId`, `durationMinutes`, and a window of one to two weeks
     (`windowStart`, `windowEnd`) in the principal's `timeZone`
   - `attendees` for everyone required (mark optional people `optional: true`)
   - `bufferMinutes` from the profile (add travel time for in-person meetings)
   - `dayStart` / `dayEnd` set to the profile's earliest and latest external
     times when they are narrower than working hours
   - `treatTentativeAsBusy: true` so existing holds are respected
   - `maxPerDay: 1` or `2` so options spread across days
2. Check `unknownAvailability`. External people usually come back unknown.
   Offer them the times rather than assuming they are free.
3. Filter the results against the profile: preferred windows first, the daily
   meeting limit (check `list_events` for that day), and no-meeting blocks.
4. Check the other party's local hours. Aim for 9:00 to 17:30 their time and
   never earlier than 8:00 or later than 19:00 unless they asked.

Offer **two or three** options on at least two different days. For VIPs, offer
three or four, with their stated preferences first.

**Time-zone rules:** state each option in the **recipient's** time zone first,
with the principal's in parentheses when they differ. Include the day of the week
and the zone, for example "Tuesday, March 3 at 10:00 a.m. PT (1:00 p.m. ET)."
Pass IANA names (`America/Los_Angeles`) to the tools. Recheck dates near
daylight-saving changes.

## Step 3: Hold, offer, book

1. **Hold** (if `holds_allowed`): for each option, `create_event` with
   `target: "principal"`, no attendees, `showAs: "tentative"`, and subject
   `HOLD – <Name> (<org>)`. Record each event ID in the task.
2. **Offer** the times with `send_email` (from the assistant, `userId` with
   `replyToPrincipal: true` and `ccPrincipal: true`), or post the draft for
   approval per the autonomy matrix. Use the scheduling templates in
   `bip-ea-client-correspondence`.
3. **Watch for the answer** in the principal's inbox (replies route there).
4. **Book:** confirm the slot is still free (`get_free_busy` or `list_events`),
   then `create_event` with `target: "assistant"`, `userId`, `attendees`,
   `subject`, `start`, `end`, `timeZone`, `location` or `teamsMeeting: true`, and
   a short agenda in `body`. The principal is invited automatically.
5. **Release holds:** `cancel_event` with `target: "principal"` on every hold
   for that request, including the chosen slot, because the real meeting now
   blocks it.

## Step 4: The calendar entry

- **Subject:** `<Their name> (<org>) / <Principal name>` for externals, or the
  agreed subject for internal meetings. Never put deal names or sensitive
  details in a subject or body; every attendee sees them.
- **Location:** full address with suite and parking or visitor notes, a Teams
  link, or who calls whom and the number.
- **Attendees:** only those agreed. Never add others without approval.
- **Body:** a short agenda the attendees may see. Put private preparation notes
  (relationship context, last interaction, things to prepare) in the task or
  briefing, not in the invite.
- Use `isPrivate: true` on holds for personal or sensitive matters.

## Rescheduling and cancellations

- **Meetings the assistant organized:** `update_event` with
  `target: "assistant"` (passing only `start` keeps the length; attendees get
  updates automatically). To cancel, `cancel_event` with a gracious `comment`.
  External changes follow the autonomy matrix.
- **They reschedule:** acknowledge graciously, run Step 2 again, and keep the
  original meeting until a new time is agreed.
- **The principal reschedules:** apologize briefly without a reason, offer two
  or three new options, and make it easy for them. VIP reschedules need approval.
- **Meetings organized by others or by the principal:** you cannot change them.
  Draft the message the principal should send, or tell them what to do in
  Outlook.
- **Conflicts:** never move an external meeting on your own to make room. Ask
  the principal which takes priority.

## Working with another assistant

When their executive assistant or chief of staff coordinates, deal with them
directly and match their formality. Agree who sends the invitation. If they
send it, it goes to the principal, who must accept it; tell the principal.

## Quality checks before sending or booking

- The dates, days of the week, and time zones agree (recompute them).
- The options are still free right now.
- Every recipient and attendee is in `allowedRecipients` and is the right
  person, with no one extra.
- The message follows `bip-ea-client-correspondence` and the autonomy matrix.
- Every hold you placed is either still needed or cancelled.
