# Merchant Scan History - Mini PRD

**TL;DR:**
The merchant page shows each Monitoring scan from 10 Dec 2026 as its own record, with only the findings that scan found and how each was handled at the time.

<br>

## Definitions

- **Scan**: one Monitoring check of one merchant URL on one date.
- **URL**: a merchant website, or a connected store. Scan results are divided by URL.
- **Finding**: a risk Atlas found on a URL. A finding is identified by its evidence: the same evidence is the same finding, new evidence is a new finding.
- **Handling**: a finding's decision, snooze, dispute, and comments.
- **Handling follows the finding**: when a later scan finds a finding with the same evidence, the finding appears in the new scan with its decision, snooze, dispute, and comments.
- **Finding log**: the list of entries Atlas adds to a finding each time something happens to it. Clients see it in the finding's Logs tab. Entries are never edited or removed.
- **Container**: the scan results for one URL on one date.
- **Latest scan**: the most recent scan of a URL that found at least one finding.

<br>

## Problem and Goal

**Problem:** The merchant page lists findings from the latest scan and earlier scans together, including findings the latest scan did not find again. The finding log shows one finding at a time, not what each scan found.

<br>

**Goal:** A client opens a merchant and sees every Monitoring scan from 10 Dec 2026, what each scan found, and how each finding was handled at that time.

<br>

**Why we need it:** Card brands, bank examiners, and regulators ask clients to prove they monitored a merchant and acted on what they found. Mastercard, Visa, and US bank examiners all expect ongoing monitoring, and AML records are usually kept for at least five years.

<br>

**Value for the client:** The client can answer "what did we know, when, and what did we do?" for any scan, straight from the merchant page.

<br>

**Why now:** Without this view, clients cannot comply with regulation.

<br>

## Key Requirements

1. Each URL and scan date with findings appears as its own container, latest first.
2. Each scan lists only the findings that scan found.
3. Older scans are read-only and show each finding's handling as it was when the next scan of that URL with findings completed.
4. A merchant with no scan since 10 Dec 2026 keeps today's view until its next scan with findings.
5. When a scan finds a finding again with the same evidence, the handling follows the finding.
6. A finding found with new evidence is a new finding, and an Approved or Under Review merchant moves to To Review.

<br>

## Feature Behavior

### Prerequisites

- None.

### Requirements

- Part 1, View scan history: what the client sees in the Monitoring tab. This phase covers Monitoring scans only. The Onboarding tab does not change.
- Part 2, A finding in later scans: what happens to a finding when a later scan finds it, misses it, or finds new evidence.

#### Part 1: View scan history

**1.1 Open the Monitoring tab**
1. The client opens a merchant and selects the Monitoring tab.
2. Atlas shows one container per URL and scan date with findings, latest first.
3. A scan that found no findings has no container.
4. If the merchant has more than one URL, each URL scanned on a date has its own container.
5. Each connected store counts as a URL and has its own container per scan date.
6. A connected store the client ignored has no containers. Its findings stay hidden, as today.
7. A URL removed from the merchant keeps its containers. Each of its container headers shows "Removed from merchant".

   ![Monitoring tab today, one container per URL and date](../images/monitoring-tab-today.png)

**1.2 Scan container**
1. Two scans of the same URL on the same date share one container.
2. Each container header shows:
   - URL.
   - Scan date.
   - URL risk level for that scan.
3. The container lists only the findings found by the scans of that URL and date.
4. Findings the scan adds later on the same date appear in the same container.
5. A finding from an earlier scan appears only if this scan found it.
6. Each finding row shows the finding, G2RS severity, client risk, and decision, as today.
7. From 10 Dec 2026, each finding log entry a scan adds records which scan added it. Atlas uses this to place each finding in its scan's container.
8. A scan that did not complete follows today's mechanism.
9. A scan held for internal analyst review gets its container when the team lead releases it, as today.
10. Until the team lead releases a held scan, the client sees no container for it and no sign that it is held.
11. A held scan adds its "Finding re-confirmed" log entries when the team lead releases it.
12. ASSUMED: for a merchant in more than one portfolio, each container shows the handling of the portfolio the client is viewing, since decisions and snoozes are kept per portfolio.

**1.3 Latest scan**
1. The latest container of each URL is open when the tab loads.
2. The client can change a finding's decision, snooze, dispute, and comments, as today.
3. ASSUMED: when Monitoring is paused, or the merchant is Terminated or reactivated, existing containers stay visible and the latest container follows today's edit rules.

**1.4 Older scans**
1. Older scan containers are closed when the tab loads.
2. The client opens a container to see the findings that scan found.
3. Each finding shows the decision, snooze, dispute, and comments it had when the next scan of that URL with findings completed.
4. Older scans are read-only.
5. ASSUMED: the finding log records each change to decision, snooze, dispute, and comments with its date. Source: the PM's brief. Not checked in code.

**1.5 Merchant with no scan since 10 Dec 2026**
1. The Monitoring tab shows the merchant's containers and findings as it does today. See the screenshot in 1.1.
2. The latest of those containers stays editable.
3. A scan with no findings does not change the view.
4. When the next scan with findings completes, today's containers move below it as older scans.
5. Those containers become read-only.
6. They show each finding's decision, snooze, dispute, and comments as they were when that scan completed.
7. The new scan appears in its own container at the top.

Note: Atlas has no clients in production yet, so every scan before this release is a test scan.

#### Part 2: A finding in later scans

**2.1 Handling follows the finding**
1. A later scan finds a finding with the same evidence.
2. It stays the same finding.
3. The handling follows the finding: its decision, snooze, dispute, and comments appear in the new scan.
4. Atlas adds a "Finding re-confirmed" entry to the finding log, as today.
5. The finding appears in the later scan's container.

   ![Finding Logs tab with Finding created and Finding re-confirmed entries](../images/finding-logs-tab.png)

**2.2 Finding not found**
1. A later scan does not find a finding.
2. The finding does not appear in that scan's container.
3. The finding log records only what a scan found. A scan that does not find a finding adds no entry to its log.
4. If a later scan finds the finding again with the same evidence, the handling follows the finding. See 2.1.

**2.3 Finding with new evidence**
1. A later scan finds a finding with new evidence.
2. Atlas creates a separate finding with its own log.
3. The new finding starts as To Review, with no comments.
4. The new finding has no dispute, even when its category has an open dispute.
5. A snooze on the URL still applies to the new finding.
6. If the merchant is Approved or Under Review, it moves to To Review.
7. A merchant in any other status keeps its status.
8. The earlier finding keeps its handling and its log.

**API**
- Clients that read findings through the API see a finding with new evidence as a separate finding. Today it stays the same finding.
- The earlier finding is still returned, with its own handling.
- Scan history is not part of the API or exports in this release.
- ASSUMED: clients that read findings through the API see no other change. Confirm with Core.

<br>

## Acceptance Criteria

**Background:**
- Given merchant Bluecat Shop with Monitoring scans of its website on 10, 11, 12, and 14 Dec 2026
- And a client user with access to the merchant's portfolio

**Rule: 1.1 Open the Monitoring tab**

**Scenario: Scans listed latest first**
- When the user opens the Monitoring tab
- Then four containers show, dated 14, 12, 11, and 10 Dec 2026 in that order

**Scenario Outline: One container per URL**
- Given the 14 Dec scan also covered \<second URL\>
- When the user opens the Monitoring tab
- Then two containers show for 14 Dec 2026, one for the merchant website and one for \<second URL\>

| second URL |
| --- |
| a second merchant website |
| a connected store |

**Scenario: Ignored connected store has no containers**
- Given the 14 Dec scan covered a connected store
- And the client ignored that connected store
- When the user opens the Monitoring tab
- Then no container shows for that connected store

**Scenario: Removed URL keeps its containers**
- Given the 14 Dec scan also covered a second merchant website
- And that website was then removed from the merchant
- When the user opens the Monitoring tab
- Then the 14 Dec container of that website shows
- And its header shows "Removed from merchant"

**Rule: 1.2 Scan container**

**Scenario: Container lists only its own findings**
- Given the 12 Dec scan found CBD and IV Therapy, and did not find Teeth Whitening
- When the user opens the 12 Dec container
- Then it lists CBD and IV Therapy
- And it does not list Teeth Whitening

**Scenario: Finding added later the same day**
- Given the 14 Dec scan adds the Steroids finding later on 14 Dec
- When the user opens the 14 Dec container
- Then Steroids is listed in it

**Scenario: Two scans on the same date share a container**
- Given the URL was scanned twice on 14 Dec 2026
- And the first scan found CBD and the second found Steroids
- When the user opens the Monitoring tab
- Then one 14 Dec container shows for the URL
- And it lists CBD and Steroids

**Scenario: Scan with no findings not shown**
- Given a Monitoring scan of the URL completes on 15 Dec 2026 and finds no findings
- When the user opens the Monitoring tab
- Then no container shows for 15 Dec 2026
- And the 14 Dec container is open and its decisions can be changed

**Scenario: Held scan not shown before release**
- Given a 15 Dec scan is held for internal analyst review
- When the user opens the Monitoring tab
- Then no 15 Dec container shows
- And nothing on the tab shows that a scan is held

**Scenario: Held scan shown after release**
- Given a 15 Dec scan is held for internal analyst review
- When the team lead releases it
- Then a 15 Dec container shows at the top of the Monitoring tab

**Scenario Outline: Held scan log entries added on release**
- Given a 15 Dec scan held for internal analyst review found CBD again with the same evidence
- And the scan \<release state\>
- When the user opens the Logs tab of CBD
- Then the log \<log entry\>

| release state | log entry |
| --- | --- |
| is not released yet | shows no entry for the 15 Dec scan |
| was released by the team lead | shows a "Finding re-confirmed" entry for the 15 Dec scan |

**Rule: 1.3 Latest scan**

**Scenario: Latest scan open and editable**
- When the user opens the Monitoring tab
- Then the 14 Dec container is open
- And the user can change the decision of each finding in it

**Scenario: Latest container of each URL open**
- Given the merchant has a second URL, last scanned with findings on 12 Dec 2026
- When the user opens the Monitoring tab
- Then the 14 Dec container of the website is open
- And the 12 Dec container of the second URL is open

**Rule: 1.4 Older scans**

**Scenario Outline: Older scan shows handling as it was when the next scan completed**
- Given the 10, 11, and 12 Dec scans each found CBD
- And CBD was changed to Risk after the 10 Dec scan completed and before the 11 Dec scan completed
- And CBD was changed to In Progress after the 11 Dec scan completed and before the 12 Dec scan completed
- When the user opens the \<scan date\> container
- Then CBD shows the decision \<decision\>
- And the decision cannot be changed

| scan date | decision |
| --- | --- |
| 10 Dec 2026 | Risk |
| 11 Dec 2026 | In Progress |

**Scenario: Older scan shows snooze, dispute, and comments as they were when the next scan completed**
- Given the 10 and 11 Dec scans found CBD
- And before the 11 Dec scan completed, the URL was snoozed, a dispute was opened on CBD, and a comment was added to CBD
- And after the 11 Dec scan completed, the snooze ended, the dispute closed, and a second comment was added to CBD
- When the user opens the 10 Dec container
- Then CBD shows the snooze, the open dispute, and only the first comment

**Scenario: Older scans closed on load**
- When the user opens the Monitoring tab
- Then the 12, 11, and 10 Dec containers are closed

**Rule: 1.5 Merchant with no scan since 10 Dec 2026**

**Scenario: Today's view kept**
- Given merchant Redbird has no scan on or after 10 Dec 2026
- When the user opens the Monitoring tab
- Then the tab shows the same containers and findings as before this release

**Scenario: New scan with no findings keeps today's view**
- Given merchant Redbird has no scan on or after 10 Dec 2026
- When a Monitoring scan of Redbird completes on 18 Dec 2026 and finds no findings
- Then the tab shows the same containers and findings as before the scan
- And the latest of those containers can still be changed

**Scenario: First new scan moves today's view to history**
- Given merchant Redbird has no scan on or after 10 Dec 2026
- When a Monitoring scan of Redbird completes on 18 Dec 2026 and finds findings
- Then an 18 Dec container shows at the top
- And the earlier containers show below it and are read-only
- And they show each finding's handling as it was when the 18 Dec scan completed

**Rule: 2.1 Handling follows the finding**

**Scenario: Handling follows the finding**
- Given Teeth Whitening was In Progress on 10 Dec and not found on 11 or 12 Dec
- When the 14 Dec scan finds Teeth Whitening with the same evidence
- Then Teeth Whitening is listed in the 14 Dec container as the same finding, In Progress
- And its snooze, dispute, and comments are unchanged

**Rule: 2.2 Finding not found**

**Scenario: Finding not found adds no log entry**
- Given IV Therapy was found on 12 Dec
- When the 14 Dec scan does not find IV Therapy
- Then IV Therapy is not listed in the 14 Dec container
- And the IV Therapy log has no entry for the 14 Dec scan

**Rule: 2.3 Finding with new evidence**

**Scenario: New evidence creates a new finding**
- Given CBD is Risk and has a comment
- And the merchant is Approved
- And the merchant URL is snoozed
- When the 14 Dec scan finds CBD with new evidence
- Then the 14 Dec container lists a separate CBD finding with decision To Review and no dispute or comments
- And the URL snooze still applies to the new CBD finding
- And the merchant is To Review
- And the earlier CBD finding keeps decision Risk and its comment

**Scenario: API returns both findings**
- Given CBD is Risk
- And a later scan found CBD with new evidence
- When a client reads the merchant's findings through the API
- Then the response holds the earlier CBD finding with decision Risk
- And it holds a separate CBD finding with decision To Review

**Scenario Outline: Merchant status after a new finding**
- Given the merchant is \<status before\>
- When a scan finds a finding with new evidence
- Then the merchant is \<status after\>

| status before | status after |
| --- | --- |
| Approved | To Review |
| Under Review | To Review |
| To Review | To Review |
| Rejected | Rejected |
| Terminated | Terminated |

<br>

## Data

**Baseline**
- Share of merchant page visits per month, across all clients, where the client opens an older scan: TBD. Source: Mixpanel.
- Findings shown on merchant pages, across all clients, that the latest scan did not find, on the release date: TBD. Source: finding log.

**Success measure**
- Increase the share of merchant page visits per month where the client opens an older scan: target TBD. The product records when a client opens an older scan.

**Recorded data**
- Which scan added each finding log entry, from 10 Dec 2026.
