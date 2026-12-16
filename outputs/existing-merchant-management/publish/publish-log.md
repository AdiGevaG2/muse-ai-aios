# Publish log

## 2026-12-03 - API parts to Confluence (Atlas space, UP)

Pushed (targeted edits, authored by Adi Geva, no comments on the pages):
- Merchant Status per Portfolio - Mini PRD (4453826781), version 6 to 7: Part 3 API, API scenarios, Activity Log events (1.8), open items, plus earlier local edits (Problem wording, list sort order, 1.9 text, sort and 1.9 scenarios).
- Manage a Merchant Across Portfolios - Mini PRD (4459790370), version 5 to 6: Part 4 API, API scenarios, open items.
- Ad-hoc Scans and Merchant Page Tabs - Mini PRD (4459888658), version 4 to 5: Part 3 API, API scenarios, open item.

Left diverged (local has it, Confluence does not):
- Manage a Merchant Across Portfolios: Turn Off Monitoring confirmation dialog (2.4) and the notification table row.
- Ad-hoc Scans and Merchant Page Tabs: earlier local UI edits (service list text, selected-count text, Ad-hoc Scans tab text, "Scan in progress" scenario replaced, new screenshots, "No second ad-hoc scan" scenario).
- Org Admin Email on Rejected or Terminated: no Confluence page exists; not published.

BI notification: Slack DM to Doron Muravnik, 2026-12-03, covering status values, new merchant fields, Activity Log events, ad-hoc scan data, with the three page links.

BI notification, corrected: second Slack DM to Doron Muravnik, 2026-12-03, summarizing the changes the PM requested (API requirements inside each mini PRD, request and response fields with exists or new, Activity Log events), with the three page links. It follows the longer first message.

## 2026-12-10 - Manage a Merchant Across Portfolios to Confluence (UP)

Pushed (full body, authored by Adi Geva, 8 inline comments kept):
- Manage a Merchant Across Portfolios - Mini PRD (4459790370), version 6 to 7: 33 prototype screenshots, with "Screenshot not updated yet" notes under 13 of them (to be updated once Dana is back); removed merchant shown in the portfolio's merchants list labeled "Removed from portfolio" (1.3.1), its Open Question removed; Remove kept separate from Terminated (1.2.10). The 2.4 Turn Off Monitoring confirmation dialog, left diverged on 2026-12-03, is now published.
- Quoted dialog text and screenshot notes inside steps render as italic paragraphs, because Confluence rejects quote blocks inside list items.

BI notification: not sent yet; pending the PM's call on whether this change affects BI.

## 2026-12-10 - Dana tagged, BI notified

- Manage a Merchant Across Portfolios - Mini PRD (4459790370), version 7 to 8: Dana Fridman mentioned in each of the 13 "Screenshot not updated yet" notes (targeted edits, no other text changed).
- BI notification: Slack DM to Doron Muravnik, 2026-12-10, approved by the PM: removed merchant stays in the portfolio's merchants list labeled "Removed from portfolio" and does not count in dashboards or exports; Remove is not a status change and is separate from Terminated. One page link.

## 2026-12-10 - New prototype screenshots

- Manage a Merchant Across Portfolios - Mini PRD (4459790370), version 8 to 9 (targeted edits): 17 screenshots replaced from the updated prototype, 2 added (removed merchant with monitoring off, Re-add confirmation with monitoring off). The 13 "Screenshot not updated yet" notes removed, since the prototype fixed them. 6 "Screenshot missing" notes added, each tagging Dana Fridman: merchants list with the "Removed from portfolio" label, Remove on the row, add failed, remove failed, "This merchant changed", and Re-add when the portfolio is inactive or has no monitoring services enabled.
- BI notification: skipped, screenshots only.

## 2026-12-14 - Manage a Merchant Across Portfolios to Confluence (UP)

- Manage a Merchant Across Portfolios - Mini PRD (4459790370), version 9 to 10 (targeted edits): scan frequency wording in 1.1.2, Add to portfolio confirmation text in 1.1.7, removal log entry text in 3.1.1, 5 "Screenshot to fix" notes tagging Dana Fridman (notes sit after the step text, not after the image). The across-34 screenshot was retaken locally but not re-uploaded (same content). Doron not notified yet.

## 2026-12-14 - Dana notified, notes rewritten

- Slack DM to Dana Fridman, 2026-12-14, approved by the PM: 4 screenshot fixes (three-dot menu, Portfolio C state, removed merchant menu, prototype-only controls) and 3 screens to add (add failed, remove failed, "This merchant changed"). Left out pending the PM: service counts note; merchants list label and Remove on the row; Re-add when the portfolio is inactive or has no monitoring services enabled.
- Manage a Merchant Across Portfolios - Mini PRD (4459790370), version 15 to 16 (targeted edits): the 4 fix notes and 3 add notes rewritten in the same wording as the message; 8 inline comments kept. Same edits in the source PRD.
- Version 16 to 17 (targeted edits), PM decision: the portfolio card shows no service counts (1.1 step 3); the counts note to Dana rewritten to match. Follow-up Slack DM to Dana Fridman, approved by the PM.
- Version 17 to 18 (targeted edits): last 3 notes to Dana rewritten (merchants list label, Remove on the row, Re-add when the portfolio is inactive). Consolidated Slack DM to Dana Fridman with every open ask, approved by the PM; the PM deletes the 2 earlier DMs.

## 2026-12-15 - One source of truth: monitoring prompt and next scan date to the Status PRD; bulk upload removed from Across Portfolios

Pushed (targeted node edits, authored by Adi Geva, all 8 inline comments kept on the Across page):
- Manage a Merchant Across Portfolios - Mini PRD (4459790370), version 20 to 21: bulk upload content removed (1.1 upload item, 1.2 Remove row item, Terms row, upload and Remove row scenarios); 2.1 reduced to a link to Status PRD 1.3; 2.3 reduced to a link to Status PRD 1.10; next scan date removed from TL;DR, Problem, Goal, Part 2 summary; Key Requirement 4 kept as struck "Old text" because it carries a comment; the 2.3 rule and "No monitoring question" scenario removed; Dana note points to Status PRD 1.10.1.
- Merchant Status per Portfolio - Mini PRD (4453826781), version 8 to 9: approval prompt (heading, message, buttons, answers, no-services case) added to 1.3; new 1.10 Next scheduled scan with screenshot; acceptance: no-question scenario and Rule 1.10. Screenshots reuse the Across page attachments.

Left diverged (local has it, Confluence does not):
- Status page 1.1.8 (next scan date and "Scan is running" while Awaiting Results) and its scenario. Live 1.1.7 also reads differently from local. Not pushed; the "Scan is running" rule is on neither Confluence page until this is resolved.

BI and Design notifications: not sent; pending the PM's call.
