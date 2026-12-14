# Atlas state model: merchant, scan, and attachments per portfolio

Platform page, not feature-specific. PRD skills read it before drafting; doc-critic checks PRDs against it. Do not rebuild it: run `scripts/state-model-check.sh` and update only the rows whose source files changed.

## Built from
| Repo | Commit | Commit date | Remote tip at build |
|---|---|---|---|
| everc-global-services | 302da1cd667274af7f01f3e1808402253481a3c8 | 2026-11-24 | a52ec079 (local was behind) |
| mlrc-analysis | 026972dd482273263b8d5fea84c80fd2cd506e21 | 2026-12-06 | 026972dd (same) |

Built 2026-12-06 from the local clones, which were behind the remote. Run the check before relying on it.
## 1. Merchant status per portfolio
Both live on the merchant-portfolio assignment row (`MA/mlrc-merchant/shared-spring/.../MerchantPortfolioAssignmentEntity.java`).

| Status | Values | Default | Source |
|---|---|---|---|
| Review | TO_REVIEW, APPROVED, IN_PROCESS, TERMINATED | none stored reads TO_REVIEW | `MerchantReviewStatus.java:8-13` (not in this diff, not rechecked); `PortfolioMerchantStatusService.java:107-109` |
| Monitoring | ACTIVE, PAUSED | none stored reads ACTIVE | `PortfolioMerchantStatusService.java:111-113` |

| Transition | Trigger | Rule | Source |
|---|---|---|---|
| Any non-Terminated to another review status | User, PATCH portfolio merchant | One assignment only; same status no-op; concurrent change gives retryable conflict; each write now records who made it (updatedBy, updatedByType) | `PortfolioMerchantStatusService.java:28-52`; `MerchantAssignmentRepository.java:306-317,646-657` |
| Terminated to anything | User | Only Reactivate, sets TO_REVIEW | `MerchantStatusService.java:25-36`; `PortfolioMerchantStatusService.java:95-99` |
| To Terminated | User | Snoozes cleared (CLEARED), findings do not return to To Review; ignored-store rows hard-deleted. The clear now fires when the assignment row changes to TERMINATED from a non-Terminated status, not from the status service | `AssignmentStreamHandler.java:236-243` (merchant-consumer); `MerchantTerminationClearConsumerService.java:23-31,103` (not rechecked) |
| Monitoring PAUSED to ACTIVE | User/API | Refused when Terminated | `PortfolioMerchantStatusService.java:100-104` |
| Monitoring ACTIVE to PAUSED | User/API, bulk REMOVE row | Any status; records the upload id as removedByUploadId, clears reactivatedByUploadId | `RowProcessor.java:356-395`; `MerchantAssignmentRepository.java:267-273` |
| Monitoring PAUSED to ACTIVE | Bulk ADD of existing merchant | Upload's portfolios only; clears removedByUploadId, sets reactivatedByUploadId; no-op if not PAUSED or Terminated | `RowProcessor.java:149-167`; `MerchantAssignmentRepository.java:621-629` |
| APPROVED/IN_PROCESS to TO_REVIEW | System, new customer-visible risk-adding finding | Not for TO_REVIEW/TERMINATED, re-scan/retry, finding under deleted-and-re-added assignment, ignored or graph-isolated store | `NewFindingReviewReopener.java:15-60` |

## 2. Scan and release states

| Item | Values | Source |
|---|---|---|
| Scan types | BOARDING, MONITORING_ON_DEMAND, SIGNUP, WEB_ID, QUICK_INSIGHTS, PLRC | `ScanType.java:10-15` |
| Scan status | 16 values (SUBMITTED ... ERROR, INVALID_DATA, CANCELED, IGNORE, RISK_SPLIT_*); API maps to SUBMITTED, IN_PROGRESS, COMPLETED, ERROR | `ScanStatus.java:11-26` (inferred that Atlas uses it) |
| Release phase | SEEDING, RELEASING, RELEASED (derived, not stored) | `ReleasePhase.java:6-29` |
| Per-merchant review state | reviewed, teamLeadApproved, hasPendingReview | `MerchantReviewStateEntity.java:41-54` |

Internal analyst review hold applies only to a Monitoring scan in a portfolio with the `monitoring-analyst-review` feature flag on (`AccountBackedMonitoringAnalystReviewFlagResolver.java:44-47`). Onboarding scans are never held: the scan's product must be MONITORING. Ad-hoc scans: not in code yet; PM decision 2026-12-06: they are not held, like Onboarding.

| Step | Behavior | Source |
|---|---|---|
| Held scan | Findings written as drafts, audience ANALYST, not in customer table | `FindingRecordHandler.java:306-329` |
| Not enrolled | Findings go straight to customer | same |
| New scan on held merchant | reviewed cleared, hasPendingReview stays true | `AnalystReviewEnricher.java:61-88` |
| Release | Team lead only; POST portfolio release; releases every pending merchant, reviewed or not | `ReleaseController.java:28-74` |
| Release effect | Drafts copied to customer table; unshown false positives withheld; hasPendingReview cleared; drafts expire after 7 days | `MerchantReleaseService.java:76-163` |
| Merchant turns pending mid-release | Needs another release | `ReleaseController.java:47-51` |

Before release the client sees nothing new from the held scan; earlier released findings stay visible (`MerchantReleaseService.java:93-95`). UI rendering not confirmed.

WebID badge: NO_WEBSITE, IDENTIFYING, AWAITING_APPROVAL, WEBSITE_IDENTIFIED, NOT_IDENTIFIED, WEBSITE_REJECTED, NONE (`WebIdBadge.java:9-23`). Triggers: ONBOARDING (once per merchant) and MANUAL (internal analyst). Client-added website ends WebID (badge NONE). Portfolio can auto-approve, but only when no other merchant in the portfolio already has the found website (`alreadyInPortfolio`); until approval lands the badge stays IDENTIFYING, and if the approval loses a race or fails the item is held as AWAITING_APPROVAL (`WebIdService.java:161-167,192,200-217`).

## 3. Attachments to a merchant in a portfolio

| Attachment | Per portfolio? | On Terminate | Add / remove / add back | Source |
|---|---|---|---|---|
| Review + monitoring status | Yes | TERMINATED | Re-added assignment gets new id | `MerchantPortfolioAssignmentEntity` |
| Finding decision | Yes `PF#{pf}#F#{finding}` | No clearing found | Not found | `FindingStatusEntityV2.java:27,65` |
| Snooze | Yes `PF#{pf}#` | Cleared | Not found | `SnoozeEntity.java:97-102` |
| Ignored connected store | Yes; only while `isolate-graph-risk` off | Hard-deleted | Not found | `IgnoredStoreEntity.java:18-27` |
| Dispute | Per (portfolio, store, category), one open | No clearing found | Not found | `DisputeEntity.java:28-33` |
| Internal analyst review state | Yes | Not examined | Not found | `MerchantReviewStateEntity.java:10` |
| Owner | Yes | Not examined | Not examined; owner writes now also record the actor | `MerchantAssignmentRepository.java:384-398` |
| WebID state | **No, one row per merchant** (`WebIdItemEntity.forMerchant(merchantId)`); records latest attempt's portfolio, plus when the scheduled fire ran and which attempt it started (`cycleScheduledAt`, `scheduledAttemptId`) | Not examined | Not examined | `WebIdItemEntity.java:14-24,28-29` |
| Profile fields | No, per organization | n/a | n/a | reverse-engineering doc |
| Comments | Not searched | | | |

Delete merchant removes all assignments (`MerchantAssignmentRepository.java:228-246`). Bulk REMOVE only pauses monitoring in the upload's portfolios and leaves the assignment row, its review status and the merchant in place (`RowProcessor.java:52-53,379-380`). Bulk ADD of a PAUSED merchant is the add back: monitoring returns to ACTIVE on the same assignment, same id (`RowProcessor.java:161-167`); an ADD for a merchant already ACTIVE in the portfolio is a duplicate (`MerchantAssignmentRepository.java:616-620`). No single-portfolio unassign or add-to-additional-portfolio path found.

## 4. Events

| Event | Changes | Source |
|---|---|---|
| UI/API patch | Review + monitoring status | `PortfolioMerchantController.java:87` |
| Reactivate | Terminated to TO_REVIEW | `MerchantStatusService.java:25` |
| Bulk ADD / REMOVE | Reactivate / pause monitoring; both stamp the uploader as updatedBy | `RowProcessor.java:161,379` |
| Bulk new merchant | Starts WebID | `RowProcessor.java:92` |
| Monitoring scan lands | Drafts or direct; reopens internal analyst review | `AnalystReviewEnricher.java:66` |
| New risk-adding finding | System reopen to TO_REVIEW | `NewFindingReviewReopener.java` |
| Team lead release | Customer sees findings | `ReleaseController.java` |
| Snooze expiry | Finding returns to TO_REVIEW | `SnoozeEntity.java:21-26` |
| New finding in uncovered category | Cancels URL snooze | `SnoozeEndReason.java:38-44` |
| Monitoring split | Skips PAUSED merchant | `MerchantSplitterService.java:103` |

## Evidence gaps
Portal/BFF UI before release; Onboarding, Monitoring and ad-hoc scan lifecycles; `isReviewManaged` body; WebID scan states beyond badge; remove/add-back effect on decisions, snoozes, disputes, ignores; comments; owner, review state and WebID on Terminate; dispute on Terminate.
