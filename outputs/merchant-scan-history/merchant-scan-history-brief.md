# Merchant Scan History - Brief

## The goal

A client opens a merchant and sees every Onboarding and Monitoring scan of it from 10 Dec 2026, and what each scan found.

## Why

Clients must monitor their merchants continuously and later prove they did. When a card brand, a bank examiner, or a regulator asks, the client has to answer: "What did we know, when, and what did we do?"

- **Card-brand rules.** Mastercard requires a website scan before a new merchant's first transaction, then ongoing monitoring. If the first scan flags something, the client has 15 days to investigate and fix it. Visa requires ongoing monitoring and proof of controls for higher-risk merchants.
- **Card-brand investigations.** When Visa investigates a merchant, the review can include the merchant's website content. Scan history shows what was on the site, when, and how the client responded.
- **Bank examiners.** US bank examiners expect ongoing merchant monitoring. AML records are usually kept for at least five years.
- **Liability.** The FTC has fined processors that ignored warning signs. A processor that followed reasonable monitoring is in a stronger position. How each finding was handled matters as much as the scan itself.

Today the merchant page shows findings from the latest scan and earlier scans in one list, including findings the latest scan did not find again. The finding log shows one finding at a time, not what each scan found.


#### Example: how the merchant page looks today

| Finding | From scan | Status | On today's scan |
| --- | --- | --- | --- |
| F1 | Today | To review | Found |
| F2 | Today | To review | Found |
| F3 | Yesterday (prev.) | No risk | Found again |
| F4 | Yesterday (prev.) | No risk | Not found again |

 * F3 and F4 was not found on today's scan, but it is still listed.

&nbsp;


## What the client will see


The client opens the Monitoring tab. 

 * Each scan is its own container, latest first.
 * If a merchant has more than one URL, each scan has one container per URL.
 * Each scan shows only the findings found on its date, including findings that come in later that day. Findings from earlier scans do not roll over.
 * Onboarding has one scan, shown in the Onboarding tab.
 * The latest scan is open and shows its findings. 
 * Older scans are closed. 
 * The client opens one to see the findings that scan found on this date. 
 * Findings look the same as today: finding, G2RS severity, client risk, and decision.


&nbsp;

#### Example: a client opens Bluecat Shop. It had Monitoring scans on 10, 11, 12, and 14 Dec 2026.

<br>

▼ **URL:** atl-shops.github.io/bluecat-shop/ · **Scan date:** 14 Dec 2026 (latest) · **URL risk level:** Critical

| Finding | G2RS severity | Client risk | Decision |
|---|---|---|---|
| Steroids | Critical | Critical | To Review |
| CBD | High | High | Risk |
| Teeth Whitening | Medium | Medium | In Progress |

- The Steroids finding is first found on this scan, so its decision is To Review.
- The CBD finding keeps the decision Risk, set on 11 Dec.
- The Teeth Whitening finding was not found on 11 and 12 Dec. It is back and keeps its earlier decision, In Progress.
- The IV Therapy finding is not listed, because this scan did not find it.
- The client can change decisions here, because this is the latest scan.

<details>
<summary><b>URL:</b> atl-shops.github.io/bluecat-shop/ · <b>Scan date:</b> 12 Dec 2026 · <b>URL risk level:</b> High</summary>

| Finding | G2RS severity | Client risk | Decision |
|---|---|---|---|
| CBD | High | High | Risk |
| IV Therapy | Low | Low | No Risk |

- The Teeth Whitening finding is not listed, because this scan did not find it.

</details>

<details>
<summary><b>URL:</b> atl-shops.github.io/bluecat-shop/ · <b>Scan date:</b> 11 Dec 2026 · <b>URL risk level:</b> High</summary>

| Finding | G2RS severity | Client risk | Decision |
|---|---|---|---|
| CBD | High | High | Risk |
| IV Therapy | Low | Low | No Risk |

- The CBD finding was marked Risk on this date.
- The Teeth Whitening finding is not listed, because this scan did not find it.

</details>

<details>
<summary><b>URL:</b> atl-shops.github.io/bluecat-shop/ · <b>Scan date:</b> 10 Dec 2026 · <b>URL risk level:</b> High</summary>

| Finding | G2RS severity | Client risk | Decision |
|---|---|---|---|
| CBD | High | High | To Review |
| Teeth Whitening | Medium | Medium | In Progress |
| IV Therapy | Low | Low | No Risk |

- The CBD finding was still To Review on this date.

</details>

&nbsp;

 * Older scans are read-only. Each shows the findings that scan found, with the decision, snooze, dispute, and comments each had on that date.

 * Scans before 10 Dec 2026 are not listed. Atlas records which scan found each finding only from that date, so it cannot show earlier scans with certainty.

<img src="images/monitoring-tab-today.png" width="700" alt="Monitoring tab of a merchant today, showing one container per scan with the URL, risk level, and last scanned date">

&nbsp;


## How a finding's handling carries to later scans

The same finding has the exact same finding ID (same evidence).

* When a later scan finds the same finding:

  - The decision stays.
  - The snooze stays.
  - The dispute stays.
  - The comments stay.

* When a scan does not find the finding, the finding is not presented under this scan.

* When a scan finds a finding with new evidence, it is a new finding. It starts as To Review, with no snooze, dispute, or comments.

## Where the data comes from

Atlas keeps a log for every finding. Clients see it today in the Logs tab of a finding. The system adds an entry each time something happens to the finding. Entries include:

- **Finding created:** a scan found it for the first time.
- **Finding re-confirmed:** a later scan found it again with the same evidence.
- **Status changed:** its decision was changed.

Entries are added and never edited or removed.

<img src="images/finding-logs-tab.png" width="700" alt="Logs tab of a finding, showing Finding created and Finding re-confirmed entries by System">

**Why we build on it:**

- It records every scan that found a finding, so scan history can come from the log.
- From 10 Dec 2026, each entry a scan adds records which scan added it, so we can show what each scan found.
- Decision, snooze, dispute, and comment changes are in the same log, so each scan can show how a finding was handled at that time.
- Entries are never edited or removed, which is what a client needs as proof.

**What Atlas will add:** Today a scan that no longer finds a finding leaves no entry. Atlas will add a "Finding not found" entry to the finding's log when a scan does not find it. The entry is added only when:

- The scan completed.
- The scan ran the service that produces the finding.

This entry shows, in the finding's Logs tab, each scan that did not find it. If a scan did not complete, or did not run that service, the finding gets no entry for that scan.

A finding found with new evidence will become a new finding. Today a later scan that finds a finding with new evidence keeps it as the same finding.
