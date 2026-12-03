# Existing Merchant Management - Org Admin Email on Rejected or Terminated - Mini PRD

**Team:** Horizon

**TL;DR:**
The org admin gets an email when a merchant is Rejected or Terminated in any portfolio. The email names the portfolio where it changed and every portfolio the merchant is in.

<br>

## Definitions

- **Merchant**: a business in the client's organization. A merchant can be in several portfolios, and has its own status in each.
- **Org admin**: a user with access to every portfolio in the organization.
- **Rejected**: a status a user sets when the portfolio decides not to work with a merchant after its Onboarding scan.
- **Terminated**: a status a user sets when the portfolio stops working with a merchant it monitors.

<br>

## Problem and Goal

The org admin does not know when a merchant is rejected or terminated in a portfolio. The merchant can stay Approved in the organization's other portfolios.

Goal: The org admin gets an email each time a merchant is Rejected or Terminated in any portfolio.

**Why we need it:** A rejection or termination in one portfolio is a signal for the org admin to check the merchant in its other portfolios.

**Value for the client:** The org admin learns about a bad actor without opening each portfolio, and can act on it in any portfolio.

<br>

## Key Requirements

1. The org admin gets an email when a merchant's status changes to Rejected or Terminated in any portfolio.
2. Each status change is in one portfolio and sends one email.
3. The email names every portfolio the merchant is in after the change.
4. No other status change and no other user triggers this email.

<br>

## Feature Behavior

### Prerequisites

- A user changed a merchant's status to Rejected or Terminated in a portfolio. See the Merchant Status per Portfolio mini PRD, 1.4 and 1.5.

### Requirements

- Part 1, Send the org admin email: when Atlas sends the email, to whom, and what it says.
- Part 2, API: the email when the status changes through the Atlas API.

#### Part 1: Send the org admin email

**1.1 When Atlas sends the email**
1. Atlas sends the email when a merchant's status changes to Rejected or Terminated in any portfolio, by any user, including the org admin.
2. The email goes to the org admin only. No other user gets it.
3. Atlas does not send the email for a change to Awaiting Results, To Review, Under Review, or Approved. This includes a change from Rejected or Terminated to another status.
4. Atlas does not send the email when a merchant is removed from a portfolio.

**1.2 One email for each status change**
1. A status change applies to one portfolio. Each change to Rejected or Terminated sends one email.
2. When users change the status in different portfolios, the org admin gets one email for each change.

**1.3 Email content**
1. Subject: "[Merchant name] was [rejected / terminated] in [portfolio name]"
2. Body:
   - "[Merchant name] was [rejected / terminated] in [portfolio name]."
   - "Status: [new status]"
   - "Changed by: [user name]"
   - "Date: [date]"
   - "Notes: [notes]". This line shows only when the user entered notes.
   - "Associated portfolios: [portfolio names]". It names every portfolio the merchant is in after the change, including the portfolio where it changed.

#### Part 2: API

A change to REJECTED or TERMINATED made through the Atlas API follows Part 1. The request is in the Merchant Status per Portfolio mini PRD, 3.2.

**2.1 When the API sends the email**
1. The API sends the email for each request the API accepts with `merchantStatus` REJECTED or TERMINATED (response 204). It sends one email for each request, because each request applies to one portfolio.
2. The API sends no email for a refused request (any non-204 response), for a request that repeats the current status, for any other status value, or when a merchant is removed from a portfolio.
3. The email goes to the org admin only, whichever caller made the request.

**2.2 Email content for an API change**

The content is as in 1.3. The fields map to the request as follows.

| Email line | Source | Always shown |
| --- | --- | --- |
| Subject and first line | The merchant name, the new status, and the portfolio in the request path | Yes |
| Status | `merchantStatus` in the request | Yes |
| Changed by | The user, or the integration name when the caller is an API integration | Yes |
| Date | The time the API accepted the request | Yes |
| Notes | `notes` in the request | Only when `notes` is sent |
| Associated portfolios | Every portfolio the merchant is in after the change | Yes |

<br>

## Acceptance Criteria

**Scenario: Email when a merchant is rejected in one portfolio**
- Given a merchant To Review in portfolios A and B after its Onboarding scan
- When a user in portfolio A rejects it with notes
- Then the org admin gets one email with the subject "[Merchant name] was rejected in A"
- And the body shows Status: Rejected, the user, the date, the notes, and Associated portfolios: A, B

**Scenario: Email names every portfolio the merchant is in**
- Given a merchant in portfolios A, B, and C
- When a user in portfolio A terminates it
- Then the email names portfolio A as the portfolio where it was terminated
- And it names portfolios A, B, and C as associated portfolios

**Scenario: One email for each status change**
- Given a merchant Approved in portfolios A and B
- When a user terminates it in portfolio A, and then in portfolio B
- Then the org admin gets two emails, one naming portfolio A and one naming portfolio B

**Scenario: Org admin rejects in one portfolio**
- Given a merchant To Review in portfolios A and B after its Onboarding scan
- When the org admin rejects it in portfolio A only
- Then the org admin gets one email that names portfolio A as the portfolio where it was rejected

**Scenario: No notes**
- Given a merchant To Review in portfolio A
- When a user in portfolio A rejects it without notes
- Then the email has no Notes line

**Scenario: No email for other status changes**
- Given a merchant Rejected in portfolio A
- When a user in portfolio A changes it to Approved
- Then Atlas sends no email

**Scenario: No email to other users**
- Given a portfolio user in portfolio A
- When another user in portfolio A terminates a merchant
- Then the portfolio user gets no email

**Scenario: No email on removal**
- Given a merchant in portfolios A and B
- When a user removes it from portfolio A
- Then Atlas sends no email

**Scenario: Email on an API termination**
- Given a merchant Approved in portfolios A and B
- When the org admin terminates it in portfolio A through the API
- Then the org admin gets one email naming portfolio A, with Associated portfolios: A, B
- And the merchant's status and monitoring in B do not change

**Scenario: Email on an API rejection with notes**
- Given a merchant TO_REVIEW in portfolios A and B after its Onboarding scan
- When a caller sends merchantStatus REJECTED with notes for portfolio A through the API
- Then the org admin gets one email with the subject "[Merchant name] was rejected in A"
- And the body shows the notes and Associated portfolios: A, B

**Scenario: No email for a refused API request**
- Given a merchant REJECTED in portfolio A
- When a caller sends merchantStatus REJECTED for A through the API
- Then the API returns 409 and no email is sent

<br>

## Data

Owner: @doron.muravnik@g2risksolutions.com

**Recorded data**
- For each email: the merchant, the new status, the portfolio where it changed, the recipient, and the date and time sent.

<br>

## Open Questions / Assumptions

- Decide the success measure and its baseline for this mini PRD. Owner: @doron.muravnik@g2risksolutions.com
- Check with Horizon whether this email follows the sender, layout, and opt-out rules in System Notifications - PRD.
- Check with Core whether an organization can have more than one org admin, and if so, whether each one gets the email.
- Define what "Changed by" shows when the change comes from an API integration. Owner: @doron.muravnik@g2risksolutions.com
