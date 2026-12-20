# Disputes test results, 2026-12-17

Atlas: https://app.g2rs.ai (prod) | Org: MLRC Playground Prod | Merchant: Redbird Commerce Inc, https://app.g2rs.ai/#/merchants/76119788-1380-4063-8bd8-ed1986e303d6
Expected behavior: Finding Disputes PRD (v18) and Spec, Confluence space UP.

Pass 16 | Fail 5 | Needs PM 2 | Blocked 0

| # | Test | Result | Note | Screenshot |
|---|---|---|---|---|
| D1 | Submit a dispute | Pass | | [1](screenshots/disputes-D1-submitted.png) |
| D2 | Ticket has link to evidence in Atlas | Needs PM | No Atlas link in the visible fields of ADISP-33 ("More fields" not opened) | [1](screenshots/disputes-jira-ADISP-33.png) |  |
| D3 | AI suggestion is internal | Pass | |  |
| D4 | Submitted email | Pass | |  |
| D5 | Second dispute on same row blocked | Pass | UI only | [1](screenshots/disputes-D5-open-dispute-ui.png) |
| D6 | Bulk dispute of 2 findings | Pass | | [1](screenshots/disputes-D6-bulk.png) |
| D7 | In Progress shows in Atlas, email | Pass | | [1](screenshots/disputes-D7-in-progress.png) |
| D8 | Internal Jira note stays hidden | Fail | See F2 | [1](screenshots/disputes-D8-internal-note-hidden.png) [2](screenshots/disputes-D8-api-comment-shown.png) |
| D9 | Additional Info Required, comment shown | Fail | See F2 | [1](screenshots/disputes-D9-additional-info.png) |
| D10 | Customer reply labelled with name | Fail | See F3 | [1](screenshots/disputes-D10-reply.png) |
| D11 | Accept: Atlas, email | Pass | Emails arrived but sit in Deleted Items | [1](screenshots/disputes-D11-accepted.png) [2](screenshots/disputes-email-list.png) |
| D12 | Reason "Wrong business model", Accept as Risk | Pass | | [1](screenshots/disputes-D12-accepted-risk.png) |
| D13 | Reject | Pass | | [1](screenshots/disputes-D13-rejected.png) |
| D14 | Dispute again after reject | Pass | | [1](screenshots/disputes-D14-rationale-required.png) |
| D15 | Answer | Pass | | [1](screenshots/disputes-D15-answered.png) |
| D16 | Answer from Additional Info Required | Pass | | [1](screenshots/disputes-D16-answer-from-additional-info.png) |
| D17 | Withdraw: Atlas, email | Fail | Atlas correct, no email in any folder. See F1 | [1](screenshots/disputes-D17-withdrawn.png) |
| D18 | Withdraw an Accepted dispute | Pass | | [1](screenshots/disputes-D18-withdraw-after-accept.png) |
| D19 | New dispute after close | Pass | | [1](screenshots/disputes-D19-new-dispute-after-accepted.png) |
| D20 | Merchant list Disputed filter | Pass | | [1](screenshots/disputes-D20-filter-accepted.png) |
| D21 | Disputed filter inside a merchant | Fail | See F4 | [1](screenshots/disputes-D21-filter-accepted-in-merchant.png) |
| D22 | Snooze then un-snooze accepted finding | Needs PM | Decision stays No Risk, dialog says To Review. No doc covers it | [1](screenshots/disputes-D22-after-unsnooze.png) |
| D23 | Hand change after outcome | Pass | | [1](screenshots/disputes-D23-hand-change.png) |

## Fails

**F1. D17: no email when a dispute is withdrawn**
- Link: https://app.g2rs.ai/#/merchants/76119788-1380-4063-8bd8-ed1986e303d6 (Redbird, ticket ADISP-38)
- Steps: 1. Open "Email Detected", Dispute tab, submit a dispute. 2. Click "Withdraw dispute", pick "To Review", confirm. 3. In Outlook search all folders for mail from no-reply@g2rs.ai with "withdrawn".
- Expected: email to submitter and assignee on every stage change (PRD P1-1, Spec FR-019).
- Actual: Atlas shows Withdrawn correctly. Search across all folders returns nothing. Emails for Submitted, Answered, Rejected and Accepted did arrive.
- Open: PRD has no exception for the person who withdraws. If one is intended, the PRD must say so.
- Note: the Accepted emails (15:03, 15:05, 15:08) are in Deleted Items, not the Inbox. An earlier version of this report called D11 a fail because the connector search did not cover that folder.
![Outlook search "withdrawn", no results](screenshots/disputes-email-withdrawn-search.png)
![Outlook: Dispute accepted emails, Deleted Items](screenshots/disputes-email-list.png)
![D17 Atlas](screenshots/disputes-D17-withdrawn.png)

**F2. D8, D9: unmarked public Jira comments reach the customer**
- Link: https://g2rs.atlassian.net/browse/ADISP-33
- Steps: 1. In Jira add a public comment not starting with "#customer" (comments 1201003, 1201017). 2. Reload the finding's Dispute tab in Atlas.
- Expected: only comments starting with "#customer" reach the thread (PRD P0-4, Spec BL-005).
- Actual: both comments show in Atlas as "G2RS Support". The internal note (1201007) stayed hidden.
- Screenshots: disputes-D8-api-comment-shown.png, disputes-D9-additional-info.png
![disputes-D8-api-comment-shown.png](screenshots/disputes-D8-api-comment-shown.png)
![Jira ADISP-33 comments](screenshots/disputes-jira-ADISP-33.png)
![disputes-D9-additional-info.png](screenshots/disputes-D9-additional-info.png)

**F3. D10: customer reply has no name in Jira**
- Link: https://g2rs.atlassian.net/browse/ADISP-33
- Steps: 1. Move ADISP-33 to Additional Info Required. 2. Reply in Atlas. 3. Read the ticket comments.
- Expected: reply labelled with the customer user's name (PRD Jira Project Setup).
- Actual: comment 1201022 reads "Customer reply in Atlas:" plus the text. No name.
- Screenshot: disputes-D10-reply.png
![disputes-D10-reply.png](screenshots/disputes-D10-reply.png)
![Jira ADISP-33 comment "Customer reply in Atlas", no name](screenshots/disputes-jira-ADISP-33.png)

**F4. D21: Disputed filter inside a merchant shows an undisputed finding**
- Link: https://app.g2rs.ai/#/merchants/76119788-1380-4063-8bd8-ed1986e303d6?disputeStages=ACCEPTED
- Steps: 1. Merchant list, More, Disputed, tick Accepted, Apply. 2. Open Redbird, Monitoring tab. 3. Repeat with Rejected only.
- Expected: only findings with a dispute at that stage (PRD P0-3).
- Actual: the MCC finding (Predicted 7995, Reported 5812, never disputed) shows under both Accepted and Rejected.
- Screenshots: disputes-D21-filter-accepted-in-merchant.png, disputes-D21-filter-rejected-in-merchant-mcc-row-shown.png
![disputes-D21-filter-accepted-in-merchant.png](screenshots/disputes-D21-filter-accepted-in-merchant.png)
![disputes-D21-filter-rejected-in-merchant-mcc-row-shown.png](screenshots/disputes-D21-filter-rejected-in-merchant-mcc-row-shown.png)
![disputes-D21-mcc-row-dispute-tab.png](screenshots/disputes-D21-mcc-row-dispute-tab.png)

## Needs PM
- D2: someone with Jira UI access should check ADISP-33 for an evidence link (PRD P0-10).
- D22: which doc owns un-snooze of an accepted finding? Atlas keeps No Risk; the snooze dialog says it returns to To Review.
