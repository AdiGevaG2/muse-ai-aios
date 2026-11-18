# Existing Merchant Management - 1. Decide on a New Merchant - Mini PRD

**TL;DR:**
A merchant is added to a portfolio and scanned. The analyst reads the results, marks the merchant Under Review, and approves or rejects it in that portfolio. Each portfolio decides on its own. When a merchant is rejected, Atlas emails the org admin.

<br>

## Definitions

Terms, statuses, and the actions available in each state are in the Overview.

<br>

## Problem and Goal

Clients cannot record a decision on a merchant based on its scan results. A merchant is monitored as soon as it is added, whether or not the client wants to work with it. Clients cannot see which merchants wait for review or who is reviewing them. When a client adds a merchant that exists in another of its portfolios, the add is blocked.

Goal: Users decide on each new merchant in each portfolio, and the org admin learns about each rejection.

**Why we need it:** Atlas replaces MerchantView. Clients need a decision step between a merchant's scan results and Monitoring.

**Value for the client:** Each portfolio decides for its own business. Users see which merchants wait for review and who is reviewing them.

**Why now:** All MerchantView clients must migrate to Atlas.

<br>

## The Journey

1. A user adds the merchant to a portfolio and sends it to Onboarding or Monitoring.
2. Atlas sets the status to To Review and scans the merchant.
3. The analyst opens the merchant and reads the scan results.
4. The analyst selects Under Review.
5. The analyst approves or rejects the merchant.
6. After a rejection, Atlas emails the org admin.
7. After an approval, if monitoring is off, Atlas asks whether to add the merchant to monitoring. This continues in Journey 2.

<br>

## Prototype

Prototypes: [Review and decide](https://claude.ai/artifact/Qnp3LHzsJHEtwJUmcmLZtq), [Scan visibility and manual scans](https://claude.ai/artifact/Q5LghGnmPje2fw5f2x76gJ)

The role switch in the prototype's settings menu exists only in the prototype.

**1. Clean scan, step 3**

<img src="../prototype/screenshots/3-02-clean-scan.png" alt="1. Clean scan" width="1442">

**2. Services column, step 3**

<img src="../prototype/screenshots/3-03-services-column.png" alt="2. Services column" width="1442">

**3. Approve confirmation, step 5**

<img src="../prototype/screenshots/1-01-approve-confirm.png" alt="3. Approve confirmation" width="482">

<br>

## Feature Behavior

### Prerequisites

- The user has access to the portfolio, with a role that can change a status. See the Overview.

### Requirements

**Step 1. Add the merchant**
- A user adds a merchant to a portfolio by single add or bulk upload, and sends it to Onboarding or Monitoring.
- With Onboarding, the Onboarding scan runs now. With Monitoring, the first scan runs in the portfolio's next scheduled cycle.
- When its client merchant key matches a merchant in the organization, Atlas associates that merchant with the portfolio. It does not block the add. What happens when the key matches an Inactive merchant is open. See Journey 4.
- The merchant is To Review in that portfolio, even if it was Rejected or Terminated in that portfolio or another one.
- Its status and monitoring in its other portfolios do not change.
- Details entered in the add update the merchant's details in every portfolio.

**Merchant list tabs**
- The merchant list has three tabs: All, Onboarding, and Monitoring. Each tab shows its merchant count.
- All lists every merchant in the current portfolio.
- Onboarding lists merchants never added to Monitoring in the current portfolio.
- Monitoring lists merchants added to Monitoring in the current portfolio.
- Every tab lists merchants in every status. A merchant stays on its tab when its status changes, including to Rejected or Terminated.

**Step 2. Status after the first scan**
- Atlas sets the status to To Review when the merchant is added to the portfolio.
- When the merchant's Onboarding scan finishes in a portfolio, its status there is To Review, even if the scan found no risk, and whatever its status was before, including Under Review. This way a user decides whether to approve or reject it.
- A merchant sent to Monitoring without an Onboarding scan has no scan results until its first scheduled scans finish. Its status until then is To Review, set when it was added.
- A running scan does not change the status.

**Step 3. Read the scan results**
- When the latest scan found nothing at Low risk or above, the merchant page shows the merchant's URL and the scan date. Under the Findings header it shows: "Clean scan. No violations or risks were found in this scan."
- The Categories column in the merchant list is renamed Services.
- The Services column lists the merchant's services that have a finding at Low risk or above, sorted by each service's highest risk level, Critical first.
- A service with no finding at Low risk or above does not show.

**Step 4. Status list before approval**
- For a merchant never Approved in the current portfolio, the status list shows To Review, Under Review, Approved, and Rejected.
- Users can select To Review or Under Review at any time. Under Review shows others in the portfolio that someone is reviewing the merchant.
- Each change applies to the current portfolio only.

**Step 5a. Approve**
1. A user selects Approved.
2. Atlas asks to confirm and names the current portfolio. The buttons are Approve and Go back.
3. The user selects Approve.
4. The status changes to Approved in the current portfolio.
5. If monitoring is off in the current portfolio, Atlas asks whether to add the merchant to monitoring. Whatever the user does next, the merchant stays Approved. This continues in Journey 2.
- If the user selects Go back in step 2, nothing changes.

**Step 5b. Reject**
- Rejected shows only for a merchant that was never Approved in the current portfolio.
1. A user selects Rejected.
2. Atlas shows a warning with an optional text box named "Merchant rejection notes" and the buttons Reject and Go back. The warning says:
   - The merchant will be rejected in the current portfolio, named in the warning.
   - Monitoring turns off in this portfolio, and no more scans run here.
   - A user can change the status later, after a confirmation.
   - The merchant's status in its other portfolios does not change.
3. The user selects Reject.
4. The status changes to Rejected, and monitoring turns off, in the current portfolio. No scheduled scan runs there, and users cannot start a manual scan there.
5. Atlas sends an email. See Step 6.
- If the user selects Go back, nothing changes.

**Step 5c. Change a Rejected status**
1. A user opens the status list of a Rejected merchant. It shows To Review, Under Review, and Approved.
2. The user selects a status.
3. Atlas asks to confirm: "Change [merchant name] from Rejected to [new status] in [portfolio name]? Monitoring stays off in this portfolio." The buttons are Change status and Go back.
4. The user selects Change status. The status changes in the current portfolio, and monitoring stays off.
5. If the new status is Approved, Atlas asks whether to add the merchant to monitoring. See Journey 2, Steps 1 and 2.
6. The merchant page shows the Turn On Monitoring link next to the Monitoring off label.
- If the user selects Go back, nothing changes.
- A scan that finishes after the rejection does not change its status there.
- A user can also add it to that portfolio again by single add or bulk upload. See Step 1.

**Step 6. Email**
- Atlas sends an email when a merchant is Rejected. It sends no email when a merchant is Approved. The email goes to the org admin only.
- Subject: "[Merchant name] was rejected in [portfolio names]"
- Body:
  - "[Merchant name] was rejected in [portfolio names]."
  - "Status: [new status]"
  - "Changed by: [user name]"
  - "Date: [date]"
  - "Notes: [notes]". This line shows only when the user entered notes.

<br>

## Acceptance Criteria

**Scenario: New merchant added**
- Given a merchant added to Atlas in portfolios A and B
- When it is added
- Then its status is To Review in portfolios A and B

**Scenario: Add a merchant terminated in another portfolio**
- Given merchant Z is Terminated in portfolio A
- When a user adds a merchant with merchant Z's client merchant key to portfolio B, by single add or bulk upload, and sends it to Onboarding
- Then merchant Z is To Review in portfolio B, on the Onboarding tab, and stays Terminated in portfolio A
- And when a user later adds it to portfolio A by single add or bulk upload, it is To Review in portfolio A

**Scenario: Onboarding scan with no risk**
- Given a merchant sent to Onboarding
- When its Onboarding scan finds nothing at Low risk or above
- Then its status is To Review
- And the merchant page shows "Clean scan. No violations or risks were found in this scan."

**Scenario: Services column**
- Given a merchant with a High finding in one service, a Critical finding in a second, and only No Risk findings in a third
- When a user opens the merchant list
- Then the Services column shows the second service, then the first, and not the third

**Scenario: Under Review stays in one portfolio**
- Given a merchant that is To Review in portfolios A and B
- When a user in portfolio A selects Under Review
- Then it is Under Review in portfolio A and To Review in portfolio B

**Scenario: Approve a merchant in one portfolio**
- Given a merchant that is Under Review in portfolio A and To Review in portfolio B
- When a user in portfolio A selects Approved
- Then Atlas asks to confirm, names portfolio A, and shows Approve and Go back
- And after the user selects Approve, it is Approved in portfolio A and To Review in portfolio B

**Scenario: Approval asks about monitoring**
- Given a merchant with monitoring off in portfolio A
- When a user in portfolio A approves it
- Then it is Approved in portfolio A
- And Atlas asks whether to add it to monitoring

**Scenario: Reject a merchant in one portfolio**
- Given a merchant that is To Review in portfolios A and B and was never approved
- When a user in portfolio A selects Rejected
- Then the warning names portfolio A and says that monitoring turns off there, that a user can change the status later after a confirmation, and that its status in other portfolios does not change
- And after the user selects Reject, it is Rejected with monitoring off in portfolio A, and To Review in portfolio B

**Scenario: Change a Rejected merchant to Approved**
- Given a merchant Rejected in portfolio A, with monitoring off
- When a user in portfolio A selects Approved and then Change status
- Then it is Approved in portfolio A, and monitoring stays off
- And Atlas asks whether to add it to monitoring

**Scenario: Merchant stays on its tab**
- Given a merchant sent to Onboarding in portfolio A
- When a user in portfolio A rejects it
- Then it stays on the Onboarding tab and counts in the Onboarding and All tab totals

**Scenario: Rejection email with notes**
- Given a merchant in portfolio A
- When a user in portfolio A rejects it and enters notes
- Then the org admin gets an email, and no other user does, with the subject "[Merchant name] was rejected in A"
- And the body shows Status: Rejected, the user, the date, and the notes

<br>

## Data

Owner: @doron.muravnik@g2risksolutions.com

**Baseline**
- Time from To Review to an Approved, Rejected, or Terminated decision: TBD, measured in the first month after Atlas launch. Source: Atlas status change records.

**Success measure**
- Decrease the time from To Review to an Approved, Rejected, or Terminated decision: target set by BI.

**Recorded data**
- The merchant's status in each portfolio, and the date of each change.
- The user who set each status.
- For each rejection: the portfolios and the notes.

<br>

## Open Questions / Assumptions

- None for this journey. Questions that span journeys are in the Overview.