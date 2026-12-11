---
name: bip-compliance-digital-social
version: 2026.12
description: >
  Reviews BIP Capital digital and social communications for SEC and FINRA
  compliance: websites and landing pages, LinkedIn/X/Instagram/YouTube posts,
  employee and executive social activity, email campaigns and newsletters,
  podcasts, webinars, video scripts, text messages, influencer or "finfluencer"
  partnerships, third-party content (likes, shares, reposts, comments, review
  sites), hyperlinks, and AI-generated content. Covers static vs. interactive
  content, adoption and entanglement, general solicitation risk, archiving, and
  off-channel communications. Usually invoked by bip-compliance-review.
---

# Digital and Social Review

Rules this skill applies:

- **SEC:** Advisers Act Rule 206(4)-1, including the definition of
  advertisement and the testimonial and endorsement rules; Rule 204-2
  recordkeeping; Regulation D general solicitation.
- **FINRA (when a broker-dealer is involved):** Rule 2210; Rule 3110
  (supervision); Rule 4511 and Exchange Act Rule 17a-4 (records); Regulatory
  Notices 10-06, 11-39, 17-18, and 24-09.

## 1. Identify the channel and content type

| Content type | Example | SEC treatment | FINRA treatment (if a broker-dealer is involved) |
| --- | --- | --- | --- |
| Static content | Website pages, profile pages, pinned or scheduled posts, ads, newsletters, videos | Advertisement if it offers advisory services | Retail communication; principal pre-approval |
| Interactive content | Live replies and comments in a real-time forum | Live oral communications are excluded only if they are extemporaneous. Written replies are not oral. | Supervised like correspondence; pre-approval not required |
| Mass email or newsletter | Campaign to a list | Advertisement (not a one-on-one communication) | Retail communication if more than 25 retail investors in 30 days |
| Podcast, webinar, or video | Prepared scripts, slides, edited recordings | Scripts, slides, and edited or rebroadcast recordings are reviewable | Retail communication when recorded or rebroadcast |
| Text or messaging app | SMS, WhatsApp, iMessage, Signal | Must happen on an approved, archived channel | Same |

## 2. Third-party content: adoption and entanglement

When BIP or its personnel interact with content created by others, BIP may be
responsible for it.

- **Adoption:** BIP explicitly or implicitly endorses or approves the
  content. Sharing, reposting, quoting, "liking" (depending on context), or
  linking with an approving comment are all examples.
- **Entanglement:** BIP participated in preparing the content, for example by
  drafting, editing, or approving a third party's post or article.

Once adopted or entangled, the content is treated as BIP's own. Apply the full
review to it. **A portfolio-company founder's post praising BIP, reshared by
BIP, is now a BIP endorsement.** Apply the testimonial and endorsement rules in
`bip-compliance-sec-marketing-rule`, section 2.

Review sites and comments: does BIP pick which reviews to show, or encourage
investors to post reviews? If it does, those reviews may be testimonials.

## 3. Hyperlinks

- Linking to third-party content can amount to adoption, especially when BIP
  selects the content or comments approvingly on it.
- Linking to a page that BIP knows or should know contains false or misleading
  content is a problem.
- Links to performance, fund documents, or the BrokerCheck page must work and
  point to the current version.

## 4. Employee and executive social media

- **Business-related posts** by personnel about BIP's services, funds, or
  performance are generally BIP communications. They need the same review as
  other marketing, and they must be archived.
- **Reposts** of BIP's approved content are usually acceptable if unchanged.
  Commentary added to a repost may need its own review.
- **Personal profiles** that state a title at BIP and discuss investing may make
  the profile itself a communication. Check it against firm policy.
- Look for **performance, fund names, or calls to action** in personal posts.
  These are the highest-risk items.

## 5. General solicitation (private funds)

Public digital channels are general solicitation by nature. When a post,
page, video, or email identifies a fund that is raising, or invites people to
invest, use the private offering check in
`bip-compliance-review/references/classification.md`. **Content that promotes a
Rule 506(b) fund on a public channel is a Blocker.**

Website-specific checks:

- Fund-specific pages: is there an accredited-investor gate (with
  verification, for Rule 506(c))? Is the gated content actually out of public
  view (not indexed by search engines, not reachable by a direct URL)?
- Remove "Invest now" or "Subscribe" calls to action from public pages for
  Rule 506(b) funds.

## 6. Influencers, "finfluencers," and paid placements

- Paying a creator, podcast host, or newsletter to mention BIP makes their
  content a compensated endorsement under SEC rules. It needs the written
  agreement, the disqualification check, and the clear and prominent
  disclosures (paid, not a client, the conflicts).
- If a broker-dealer is involved, FINRA treats content created by a paid
  influencer that the member is entangled with as the member's communication,
  subject to Rule 2210 and to supervision.
- "Ambassador," affiliate, and referral programs are compensated promoter
  arrangements, whatever they are called.

## 7. AI-generated content

- Content drafted with generative AI is subject to the same rules as any other
  content. The firm is responsible for it (FINRA Regulatory Notice 24-09).
- Check for AI hallucinations: invented statistics, citations, quotes, or
  performance figures. Treat every AI-drafted fact as unsubstantiated until it
  is traced to a source.
- AI-generated images of people who look like clients or investors may imply
  testimonials. Flag them.
- Chatbots on the website that answer investor questions: flag as a principal
  note. They need supervision, archiving, and limits on what they may say about
  performance and offerings.

## 8. Recordkeeping and off-channel communications

- Every business communication about BIP's advisory services or funds must
  happen on an **approved channel that is archived**. Check the approved list in
  section 9 of the firm profile.
- The SEC has brought many enforcement actions over off-channel communications
  (personal texts and messaging apps used for business). Flag any material or
  workflow that relies on unapproved channels, for example "text me for more
  info" with a personal number, or WhatsApp groups for investors.
- Social posts, edits, and deleted posts must be captured by the archiving
  system. Confirm it covers the platform used.

## 9. Platform-specific checks

- **Character limits:** if a post is too short for the required disclosures,
  it may link to them, but only where that is allowed. Testimonial and
  endorsement disclosures generally must be in or next to the content, not
  behind a link. Performance on a short-form platform is rarely workable.
  Recommend removing it.
- **Video:** disclosures must be on screen long enough to read, and/or spoken.
  Check legibility (size, contrast, and on-screen time).
- **Podcasts and audio:** disclosures must be spoken. Show notes alone are not
  enough for key disclosures.
- **Paid ads and boosted posts:** treat as static content even when they
  started as an organic post.

## Currency check

Verify these before relying on them:

- FINRA Regulatory Notices on social media and digital communications, and
  FINRA's most recent findings on influencer programs;
- SEC Marketing Rule FAQs and risk alerts that address social media, adoption,
  and entanglement; and
- the status of SEC and FINRA recordkeeping enforcement and any rule changes
  on electronic communications.

## Output

Return findings in the format of
`bip-compliance-review/references/report-template.md`. For each finding, give
the platform and whether the content is static or interactive.
