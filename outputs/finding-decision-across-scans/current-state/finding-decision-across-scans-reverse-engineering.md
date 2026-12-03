# Reverse Engineering: Finding decision across scans (Atlas)

Scope (derived): Atlas today; Strict on the four open points. Verified 2026-12-01 against `evercompliant/mlrc-app` HEAD 3fb5e57. Production runs d9b51f0 (prod image tag in mlrc-infra); no finding, status, risk or BFF file changed between the two. The separate repos in `code-repos-git/atlas-platform` (mlrc-finding, mlrc-status, mlrc-bff-2.0, mlrc-risk) stopped at 2026-10-04 and are not what production builds from. Front end: marketview-portal 8c9a8f83.

## Executive Summary
- A finding is the same finding when store, product, evidence URL and category are all identical. Its ID is computed from those four, so the same finding gets the same ID on every scan. (mlrc-finding `FindingEntityV2`, RT-1286)
- The user's decision (To Review / In Progress / Risk / No Risk) is stored in mlrc-status against that ID. A new scan never overwrites it: the status write is "save only if new". (`FindingStatusProcessor.processFindings`)
- A scan only adds or overwrites findings it found. Nothing in the code removes or deactivates a finding the scan did not find. (`FindingConsumerService.saveFindings` is a plain batch write)
- So: use case 1 shows the finding with No Risk. Use cases 2 and 3 are not touched by the new scan.

## Current Behavior by Use Case
| Case | Today's scan | What the user sees | Evidence |
|---|---|---|---|
| 1. Finding x, decision No Risk | Finds exact x | x is shown with No Risk. The scan refreshes the finding data; the decision stays. | Fact |
| 2. Finding z, decision Risk | Does not find z | z is still shown, with Risk. | Fact |
| 3. Finding y, decision No Risk | Does not find y | y is still shown, with No Risk. | Fact |

"Exact" means the evidence URL is identical. If x reappears on a different evidence URL, a different product, or under a different category, it is a new finding with status To Review, and the old x keeps its decision.

## Business Rules to Preserve
1. Finding identity = store + product + evidence URL + category. Same identity, same ID on every scan. (Fact)
2. A decision belongs to the finding ID, not to the scan. A new scan never resets it. (Fact)
3. A new finding starts as To Review. (Fact: `FindingStatus` default)
4. No Risk removes the finding from the merchant's risk contribution; To Review, In Progress and Risk count at the finding's severity. (Fact)
5. A scan does not deactivate findings it did not find. (Fact: no code path found)
6. A finding is hidden only when its category is not active in the client's category configuration (`active=false`). (Fact)
7. Monitoring portfolios with analyst review: the scan reopens the merchant for review, and active findings go through the analyst queue. A decision is attached to the finding the same way for analyst and customer. (Fact, RT-1484)
8. Snooze: a new finding in a category the snooze did not cover cancels the store's snooze and returns its findings to To Review. (Fact, RT-1442)

## Confirmed exceptions
- MCC findings are different: a newer MCC finding, or a later scan whose MCC check finds no mismatch, deactivates the older MCC finding. It disappears from the client's list and its risk contribution is dropped. (mlrc-app `MccFindingService`: supersede and `retireWithoutFinding`)
- Snooze: if a scan finds a finding in a category the store's snooze did not cover, the snooze is cancelled and every finding on that store is set to To Review, including ones the user marked No Risk or Risk. (mlrc-app `SnoozeReconciler.reconcileNewCategoryAgainstUrlSnooze`)
- Risk: the store's risk contributions are merged, not replaced. A scan updates only the findings it found; z keeps contributing at its last severity. (mlrc-app `RiskContributionsServiceV2.updateFindingSeveritiesBatch`, `RiskContributions.updateContributor`)
- Evidence page: the scan engine's evidence URL is hashed as received. The URL normalizer runs on the store URL, not the evidence URL, so any difference in the evidence address (for example a query parameter) creates a new finding. (Inferred from mapping by field name; `FindingExtractorService`, `FindingV2Mapper`)

## Gaps / Unknown
- Resolved: the merchant findings page loads every finding the merchant has ever had, with no filter by scan. It hides only findings in inactive categories and findings held for analyst review. (mlrc-finding `FindingApiService.getFindingList` / `matchesAudience`; mlrc-bff-2.0 `FindingServiceImpl.getFindingsByMerchant`)
- Resolved: a finding the scan no longer detects keeps counting toward risk at its last severity, unless its decision is No Risk or it is an MCC finding.

## Conflicts / Product Decisions
- If confirmed, cases 2 and 3 mean a fixed issue stays in the list and, for Risk or To Review, keeps counting toward risk indefinitely. That is a product call: auto-resolve findings not found in a later scan, or keep them.

## Evidence Gaps
- Front end confirmed (marketview-portal 8c9a8f83, 2026-12-01): no filter by scan or date. It drops only findings missing required fields and redirect findings with no redirected URL (`useMerchantFindings.ts` `isValidFinding`, `isRenderableFinding`). The decision shown comes from the stored status (`normalizeDecision(finding.status)`). The store's scan date is the newest finding date on that store, not the scan itself (mlrc-bff-2.0 `StoreFindingMapper.lastScannedFromFindings`).
- Core scan engine (what it emits per scan) not read.
- Confluence/Jira not searched.
