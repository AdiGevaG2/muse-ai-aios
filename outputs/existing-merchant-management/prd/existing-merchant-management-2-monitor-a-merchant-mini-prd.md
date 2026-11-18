# Existing Merchant Management - 2. Monitor a Merchant - Mini PRD

**TL;DR:**
After approval, the analyst adds the merchant to monitoring in the current portfolio. Atlas scans it on the portfolio's schedule and shows when it scans next. A scan with a risk finding sets the merchant back to To Review. The analyst can scan it now, and can terminate it in the portfolio.

<br>

## Definitions

Terms, statuses, and the actions available in each state are in the Overview.

<br>

## Problem and Goal

Clients cannot choose whether a merchant is monitored in each of their portfolios. A merchant is monitored as soon as it is added. Clients cannot see when a merchant will be scanned next. To scan a merchant outside the schedule, they ask support. When a merchant is terminated in one portfolio, the org admin does not find out.

Goal: Users choose whether each approved merchant is monitored in their portfolio, see when it is scanned next, scan it when they need to, and terminate it in a portfolio that stops working with it.

**Why we need it:** Atlas replaces MerchantView. Clients need to choose where a merchant is monitored and to control when it is scanned.

**Value for the client:** A client with portfolios per jurisdiction, vertical, or product line can monitor a merchant in one portfolio and not in another, and terminate it in one portfolio while keeping it Approved in another. Users know when each merchant is scanned next and can scan it outside the schedule.

**Why now:** All MerchantView clients must migrate to Atlas.

<br>

## The Journey

1. After an approval, Atlas asks whether to add the merchant to monitoring in the current portfolio.
2. The analyst selects Add to monitoring. Monitoring turns on in the current portfolio.
3. If the analyst skipped this, they turn on monitoring later with the Turn On Monitoring link.
4. The merchant shows the date of the next scheduled scan for each service.
5. The analyst can scan the merchant now.
6. A scan with a new risk finding sets the status to To Review. The analyst reviews the merchant again.
7. When the portfolio stops working with the merchant, the analyst terminates it there. Monitoring turns off there. Atlas emails the org admin.

<br>

## Prototype

Prototypes: [Review and decide](https://claude.ai/artifact/Qnp3LHzsJHEtwJUmcmLZtq), [Portfolio assignment and monitoring](https://claude.ai/artifact/LsZrgU3Gfy8S3SG5BGw6VF), [Scan visibility and manual scans](https://claude.ai/artifact/Q5LghGnmPje2fw5f2x76gJ)

The role switch in the prototype's settings menu exists only in the prototype. The prototype still shows a monitoring modal with a list of portfolios. That modal no longer applies: monitoring turns on in the current portfolio only.

**1. Monitoring question after approval, step 1**

<img src="../prototype/screenshots/1-02-monitoring-question.png" alt="1. Monitoring question after approval" width="482">

**2. Turn On Monitoring link, step 3**

<img src="../prototype/screenshots/2-02-turn-on-monitoring-link.png" alt="2. Turn On Monitoring link" width="1442">

**3. Next scheduled scans and Scan Now, steps 4 and 5**

<img src="../prototype/screenshots/3-01-next-scans-and-scan-now.png" alt="3. Next scheduled scans and Scan Now" width="1442">

**4. Manual scan started, step 5**

<img src="../prototype/screenshots/3-04-scan-started.png" alt="4. Manual scan started" width="422">

**5. Manual scan blocked while a scan is running, step 5**

<img src="../prototype/screenshots/3-05-scan-already-running.png" alt="5. Manual scan blocked while a scan is running" width="422">

**6. Terminate warning with notes, step 7**

<img src="../prototype/screenshots/1-03-terminate-with-notes.png" alt="6. Terminate warning with notes" width="482">

<br>

## Feature Behavior

### Prerequisites

- The merchant is associated with the current portfolio. The journey starts after an approval, but a user can turn on monitoring before one with the Turn On Monitoring link.

### Requirements

**Steps 1 and 2. Monitoring question**

After a user approves a merchant whose monitoring is off in the current portfolio, Atlas asks about monitoring in the current portfolio only. The user does not choose portfolios. What Atlas shows depends on whether the current portfolio has monitoring services.

When the current portfolio has monitoring services, Atlas shows:
- Heading: "Add [merchant name] to monitoring?"
- Message: "[Merchant name] is Approved. Monitoring scans this merchant on a schedule and notifies you when a new risk finding appears."
- The buttons Add to monitoring and Not now.

When the user selects Add to monitoring:
1. Monitoring turns on in the current portfolio, and its schedule starts.
2. The merchant moves to the Monitoring tab of the current portfolio.
3. The merchant page shows a Monitoring on label, and its row shows "Monitored".
4. Its monitoring in its other portfolios does not change.

When the user selects Not now, or closes the question with X or Escape, the merchant stays Approved with monitoring off, and the merchant page shows the Turn On Monitoring link.

When the current portfolio has no monitoring services, Atlas shows:
- Heading: "Monitoring is not available in [portfolio name]"
- Message: "[Portfolio name] does not include monitoring services. To monitor [merchant name], add it to a portfolio that includes monitoring services."
- The buttons Add merchant to a different portfolio and Go back.

Add merchant to a different portfolio opens the Add to portfolio modal, described in Journey 3. Go back closes the message. In both cases, the merchant stays Approved with monitoring off in the current portfolio.

**Step 3. Turn On Monitoring link**
- When monitoring is off, the status is To Review, Under Review, or Approved, and the merchant is not removed from the current portfolio, the merchant page shows a Turn On Monitoring link next to the Monitoring off label.
- The link does not show when monitoring is on, or when the status is Rejected or Terminated.
- The link shows the same message as Steps 1 and 2, for the current portfolio, without the sentence "[Merchant name] is Approved." When the current portfolio has monitoring services, the message is "Monitoring scans this merchant on a schedule and notifies you when a new risk finding appears."
- Turning on monitoring from the link does not change the status.

**Step 4. Next scheduled scan**
- When monitoring is on, the merchant shows the date of the next scheduled scan for each service in the current portfolio.
- When monitoring is off, it shows no date.

**Step 5. Manual scan**

A user can scan any merchant that is not Rejected, Terminated, or removed from the current portfolio.
1. The user starts a manual scan with Scan now, from the merchant page or row.
2. Atlas starts the scan and confirms that it started.
- Manual scans have no quota.
- When any scan, manual or scheduled, is running on a merchant, a manual scan of it is blocked. Atlas shows "A scan is already running for this merchant."

**Step 6. Status after a later scan**
- A scheduled scan or manual scan that finds a new risk finding sets the status to To Review in the portfolio where it ran. This includes a finding that an earlier scan also found.
- A scheduled scan or manual scan with no new risk finding leaves the status as it is. This includes scans with no findings, or with No Risk findings only.
- A running scan does not change the status.
- A scan that finishes after the merchant was Rejected or Terminated in a portfolio does not change its status there.

**Status list after approval**
- Once the merchant is Approved in the current portfolio, Terminated replaces Rejected in the status list. The list shows To Review, Under Review, Approved, and Terminated.
- Rejected and Terminated never show together.

**Step 7. Terminate**
- Terminated shows only for a merchant that was Approved before in the current portfolio.
1. A user selects Terminated.
2. Atlas shows a warning with an optional text box named "Merchant termination notes" and the buttons Terminate merchant and Go back. The warning says:
   - The merchant will be terminated in the current portfolio, named in the warning.
   - Monitoring turns off in this portfolio, and no more scans run here.
   - A user can change the status later, after a confirmation.
   - The merchant's status in its other portfolios does not change.
3. The user selects Terminate merchant.
4. The status changes to Terminated, and monitoring turns off, in the current portfolio. No scheduled scan runs there, and users cannot start a manual scan there.
5. Atlas sends an email.
- If the user selects Go back, nothing changes.

**Change a Terminated status**
1. A user opens the status list of a Terminated merchant. It shows To Review, Under Review, and Approved.
2. The user selects a status.
3. Atlas asks to confirm: "Change [merchant name] from Terminated to [new status] in [portfolio name]? Monitoring stays off in this portfolio." The buttons are Change status and Go back.
4. The user selects Change status. The status changes in the current portfolio, and monitoring stays off.
5. If the new status is Approved, Atlas asks whether to add the merchant to monitoring. See Steps 1 and 2.
6. The merchant page shows the Turn On Monitoring link next to the Monitoring off label.
- If the user selects Go back, nothing changes.
- A user can also add it to that portfolio again by single add or bulk upload. See Journey 1.

**Email**
- Atlas sends an email when a merchant is Terminated. The email goes to the org admin only.
- Subject: "[Merchant name] was terminated in [portfolio names]"
- Body:
  - "[Merchant name] was terminated in [portfolio names]."
  - "Status: Terminated"
  - "Changed by: [user name]"
  - "Date: [date]"
  - "Notes: [notes]". This line shows only when the user entered notes.

<br>

## Acceptance Criteria

**Scenario: Add to monitoring after approval**
- Given a merchant with monitoring off in portfolios A and B, where portfolio A has monitoring services
- When a user in portfolio A approves it and selects Add to monitoring
- Then monitoring is on in portfolio A and the merchant is on the Monitoring tab there
- And monitoring stays off in portfolio B

**Scenario: Portfolio without monitoring services**
- Given portfolio A has no monitoring services
- When a user in portfolio A approves a merchant
- Then Atlas shows "Monitoring is not available in A" with Add merchant to a different portfolio and Go back
- And after the user selects Go back, the merchant is Approved with monitoring off in portfolio A

**Scenario: Not now after approval**
- Given a merchant with monitoring off in portfolio A
- When a user in portfolio A approves it and selects Not now
- Then the merchant is Approved with monitoring off
- And the merchant page shows the Turn On Monitoring link next to the Monitoring off label

**Scenario: Turn on monitoring from the link**
- Given a To Review merchant with monitoring off in portfolio A, where portfolio A has monitoring services
- When the user selects Turn On Monitoring and then Add to monitoring
- Then monitoring is on in portfolio A
- And the merchant stays To Review

**Scenario: Next scheduled scan after monitoring turns on**
- Given monitoring turned on for a merchant in portfolio A
- When a user opens the merchant in portfolio A
- Then it shows the next scheduled scan date for each service in portfolio A

**Scenario: Manual scan of a merchant**
- Given a merchant that is To Review in portfolio A, with no scan running
- When a user in portfolio A starts a manual scan of it
- Then the scan starts
- And Atlas confirms that it started

**Scenario: No manual scan for a rejected merchant**
- Given a merchant Rejected in portfolio A
- When a user opens the merchant in portfolio A
- Then manual scan is unavailable

**Scenario: Manual scan blocked during a running scan**
- Given a merchant with a scheduled scan running
- When a user starts a manual scan of it
- Then no scan starts
- And Atlas shows "A scan is already running for this merchant."

**Scenario: New risk finding in one portfolio**
- Given a merchant Approved in portfolios A and B
- When a scan in portfolio A finds a new finding at Low risk
- Then it is To Review in portfolio A and Approved in portfolio B

**Scenario: Finding found again on a later scan**
- Given a merchant Approved in portfolio A after an earlier scan found a High risk finding
- When a later scan in portfolio A finds the same finding again
- Then it is To Review in portfolio A

**Scenario: No risk finding**
- Given an Approved merchant
- When a scan finds No Risk findings only
- Then it stays Approved

**Scenario: Terminated replaces Rejected**
- Given a merchant that was Approved in portfolio A and is now To Review there
- When a user in portfolio A opens the status list
- Then the list shows Terminated and not Rejected

**Scenario: Portfolio user terminates in one portfolio**
- Given a monitored merchant Approved in portfolios A, B, and C, and a portfolio user in portfolio A
- When the user selects Terminated and then Terminate merchant
- Then it is Terminated with monitoring off in portfolio A
- And it stays Approved and monitored in portfolios B and C

**Scenario: Change a Terminated merchant to To Review**
- Given a merchant Terminated in portfolio A, with monitoring off
- When a user in portfolio A selects To Review and then Change status
- Then it is To Review in portfolio A, and monitoring stays off
- And the merchant page shows the Turn On Monitoring link next to the Monitoring off label

**Scenario: Termination email goes to the org admin only**
- Given a merchant in portfolio A, and user X with access to portfolio A
- When a user in portfolio A terminates the merchant
- Then the org admin gets an email with the merchant, portfolio A, Terminated, the date, and the user
- And user X gets no email

<br>

## Data

Owner: @doron.muravnik@g2risksolutions.com

**Baseline**
- Number of support requests for on-demand rescans: TBD. Source: support tickets.

**Success measure**
- Decrease support requests for on-demand rescans: target set by BI.

**Recorded data**
- The user who added each merchant to Monitoring.
- For each manual scan: the merchant, the portfolio, the user, and the date.
- For each termination: the portfolios and the notes.

<br>

## Open Questions / Assumptions

- Decide whether a user can turn monitoring off for an Approved merchant.
- Confirm the wording of the message shown when the current portfolio has no monitoring services.
- Check with Core whether the platform can show the next scheduled scan date for each service of each merchant.
