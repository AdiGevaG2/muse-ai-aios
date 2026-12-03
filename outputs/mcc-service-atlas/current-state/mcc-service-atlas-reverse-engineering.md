# Reverse Engineering: MCC Service in Atlas - Reported vs Not Reported MCC

Verified: 2026-12-01 | Mode: Quick | Source: Atlas (target is the same) | Core engine for contrast
Repos read (local, read-only): `atlas-platform/mlrc-finding` (branch develop, b11f95a8, 2026-10-04; its last commit says the repo is being archived into the MLRC monorepo, so newer code may live there: UNKNOWN), `core` (5bc5a3e, 2026-11-18; remote probe returned nothing, local read only), `atlas-platform/marketview-portal`.

## Executive Summary

- Atlas compares the MCC the client reported for the merchant with the MCC Atlas detected on each store URL. The logic is `MccMismatchService` in `mlrc-finding` (ticket RT-1491). [confirmed in code]
- The result is one of five states: MATCH, MISMATCH, NO_REPORTED_MCC, NO_DETECTED_MCC, PROCESSING_FAILURE. Only MISMATCH creates a finding (category 76, shown as "MCC Mismatch").
- No reported MCC is not a mismatch and creates no finding. The state travels to the callback and the portal shows the detected code with reported "None" and no result.
- Reported MCC belongs to the merchant, not the URL. Every declared URL of the merchant is compared against the same reported list.
- This corrects the earlier PayPal MCC reverse engineering (2026-08-30), which found no comparison in Atlas: the service exists in `mlrc-finding`.

## Current Behavior: Scenarios

Comparison runs only when all gates pass:

1. MCC is enabled on the product config for the account, portfolio and product. Otherwise nothing is evaluated or sent.
2. The scan carries a portfolio and product.
3. The declared (original) store has at least one active finding. A store with none is skipped, so states that raise no finding are lost there (code comment "ponytail").
4. Graph-discovered stores are never compared, because the client did not declare them.

| # | Client reported MCC | Atlas detected MCC on the URL | State | Finding created | What the client sees |
|---|---|---|---|---|---|
| 1 | Yes | Detected, same code or same MCC group as any reported code | MATCH | No | Reported and detected side by side with Match |
| 2 | Yes | Detected, none in a reported code's group | MISMATCH | Yes: MCC Mismatch, confidence 100, on the declared URL | Reported and detected with Mismatch; severity and risk follow the finding |
| 3 | No | Detected | NO_REPORTED_MCC | No mismatch finding; the predicted-MCC finding is still written | MCC section on the store: Predicted code, Reported "None", Match "-", plus Severity, Risk and Decision. State sent in callback. Confirmed by portal code and automated UI test `mcc-parity.spec.ts` (RT-1672, RT-1674) |
| 4 | Yes | Nothing detected | NO_DETECTED_MCC | No | State and reported code in callback only |
| 5 | No | Nothing detected | NO_DETECTED_MCC | No | Same as 4, without a reported code. The detected check runs first |
| 6 | Any | Comparison errors twice | PROCESSING_FAILURE | No | State only |

Sources: `MccMismatchService.compare` and `MccState`; portal handling in `useMerchantFindings.ts` and `mccFinding.test.ts`; callback checks in `ufp-automation/tests/merchant-ui/merchants.spec.ts`.

## Business Rules to Preserve

1. Match means same MCC code or same MCC group. Different codes in one group match.
2. Several reported codes are allowed. One match against any detected code clears the store, even if another detected code differs.
3. Generic codes (nine, for example 5999, "could not classify") are ignored as detections. A reported generic code matches only on its exact code, not by group.
4. Detected codes count even when that code's own category is switched off for the account. One MCC on/off flag controls the whole feature.
5. The mismatch finding sits on the declared URL, not a redirect destination, so a rescan does not create a second mismatch.
6. The evidence shows one reported code (the merchant's first); every reported code takes part in the comparison.
7. Only MISMATCH creates the MCC Mismatch finding. MATCH and NO_REPORTED_MCC still show the predicted-MCC finding in the store's MCC section.
8. Risk: the predicted-MCC finding feeds store and merchant risk like any finding, at its MCC category's risk level (account level, else default), when that category is enabled for the account. The MCC Mismatch finding adds its own category's level on top. The risk service has no MCC-specific rule (`mlrc-risk` RiskCalculationService; `mlrc-finding` sends only active findings). Category risk levels are account config, not code: UNKNOWN per code. No automated test checks merchant risk from a predicted MCC.

## Legacy contrast (Core engine, the other MCC path)

- Core's own MCC plugin treats a missing reported MCC as no mismatch, scores the finding 10 on match and 80 on mismatch, and skips the check for non-English sites. A "missing MCC" insight is raised only for underwriting scans with insights output on.
- Core never raises the mismatch for Atlas, because `mlrc-analysis` sends it no reported MCC (0 of 13,223 production responses with an MCC finding had it, per the code comment).

## Gaps / Evidence Gaps

- Whether a merchant can carry a per-URL reported MCC: none found. The store model has no MCC field (earlier finding, `StoreEntity`).
- Rows 4 to 6 may never reach the client when the store has no active findings (gate 3); impact on callback consumers: UNKNOWN.
- The generated BFF client comment says only MATCH, MISMATCH and NO_REPORTED_MCC reach the portal MCC row; this does not conflict with row 4 but the exact portal behavior for NO_DETECTED_MCC is not confirmed.
- Non-English sites: the Atlas service has no language check; whether Core's English-only detection limits what Atlas can compare: UNKNOWN.
- Newer code in the MLRC monorepo not read.

## Decisions for the PM

- Should NO_REPORTED_MCC be surfaced to analysts as a gap (action: ask the client for an MCC) instead of staying informational? Product call, not in code.

## Newer code (MLRC monorepo `mlrc-app`, read 2026-12-02 via GitHub)

- The comparison moved to `MccFindingService`. Each store and product now gets one MCC finding in the predicted code's own category, on MATCH, MISMATCH and NO_REPORTED_MCC. The separate MCC Mismatch finding (category 76) is retired. Rows 1 to 3 and rules 7 and 8 above describe the older code; re-verify before use.

## Specialty MCC (definition: Slack and Confluence summary supplied by the PM, 2026-12-02)

Specialty MCCs are a fixed list of high-risk codes (5967, 7273, 7995, 5122, 5912, 6051, 6012, 4816, 5816, 6211, 5966, 5968, 5993, 7841) mapped one-to-one from content categories and returned even when MCC is off.

- Atlas has no specialty-specific logic. The category catalogue carries an `isHighRiskMcc` flag, but no Atlas service reads it.
- MCC on: Core's per-URL predicted codes are folded into the one MCC finding (`FindingRecordHandler.withMccFinding`, `mlrc-app`).
- MCC off: the fold is skipped and Core's per-URL MCC findings pass through unchanged as ordinary findings (same method, `!verdict.evaluated()` branch). The older code notes about 7,000 production scans carried MCC detections with MCC off, which fits specialty MCCs.
- Risk with MCC off: those findings reach the risk service like any active finding, at their category's risk level. Inference from code, not tested.
- UI with MCC off: UNKNOWN. The MCC section stays empty (automated test), but whether the per-URL specialty finding appears in the regular findings list was not traced. That test used 7801, which is not on the specialty list, so it does not cover specialty MCCs.

## Specialty MCC: Atlas vs MV (2026-12-02)

| Question | Atlas (`mlrc-app` via GitHub, portal develop 2026-12-01) | MV (`merchant-view-legacy-ec`, local) |
|---|---|---|
| Specialty-specific logic | None. `isHighRiskMcc` exists in the category catalogue; no Atlas service reads it | `isHighRiskMcc` gates detection for non-MCC clients (`MCCAdjustmentLogic.java:102`, see correction below) and groups high-risk MCCs in the risk matrix and smart filter (`risk-matrix.component.ts:214-238`, `category-filter.component.ts:89-110`) |
| When MCC is requested from Core | Product MCC on and the request includes MCC (`CoreRunConfigurationFactory.isMcc`) | Client MCC setting per scan type; scheduled monitoring never requests MCC (`CoreRunConfigurationsGenerator.java:124-128`) |
| MCC-type findings arriving with MCC off | Pass through unchanged as ordinary findings (`FindingRecordHandler.withMccFinding`, not-evaluated branch). Older code notes ~7,000 production scans carried MCC detections with MCC off | Stored as they arrive, no flag filter (`MCCFindingHandler.java:31-56`) |
| UI with MCC off | No MCC section, no MCC in callback. Findings arriving anyway show as regular rows in the findings list: the BFF renders only the folded MCC finding as the section, all others as rows, and the portal does not filter MCC rows (`FindingPresentationAssembler`, `useMerchantFindings.isRenderableFinding`). Shown only if that category is active for the account | MCC filter hidden; findings list has no flag check, so arriving MCC findings likely show (inferred) |
| UI with MCC on | One MCC finding per store in the MCC section: predicted, reported, match | MCC filter shown; MCC evidence dialog with reported and detected |
| Risk | Same as any finding, at the category's risk level; no MCC rule (`mlrc-risk`) | Client sets severity per category, including the high-risk MCC group (inferred it affects score). Risk calculator rules outside the repo: UNKNOWN |
| No reported MCC | Section shows Reported "None", Match "—" | Evidence dialog "MCC Reported" renders blank; mismatch evidence built only with a reported MCC |

**Same:** neither platform has scan-time specialty logic; both keep whatever MCC findings Core returns when MCC is off.
**Different:** MV groups high-risk MCCs as one configurable group in the risk matrix and filters; Atlas does not. Atlas shows specialty codes with MCC off only as plain finding rows, outside the MCC section and the callback's MCC block.
**UNKNOWN:** Core's rule for returning specialty MCCs when MCC is off (not found in the `core` clone); MV risk calculator rules.

## Specialty, Registration and Prohibition: MV vs Atlas (2026-12-03)

Scope: MV and Atlas, Quick. Sources: `merchant-view-legacy-ec` (local, master 0ea9af4, 2026-09-06), `unified-platform-new` (local, same clone date; may be behind remote), Confluence "PRD: MCC Registration and Prohibition Flags" (UP 4365942797, draft v6, Gal Sahar, 2026-11-04) and "Registration and Prohibition Flags: Discovery" (CATS 4339204103).

### Correction to the earlier MV finding

MV uses `isHighRiskMcc` in the backend, not only in the UI. For a client without the MCC setting, MV keeps a detected MCC finding only when its code is flagged high-risk; every other detected MCC is dropped (`MCCAdjustmentLogic.java:102`). This is how specialty MCCs reach non-MCC clients in MV. The reported-MCC finding and the mismatch finding are created only for MCC clients (`MCCAdjustmentLogic.java:64`).

### Summary table

| Topic | MV | Atlas |
|---|---|---|
| Who is an "MCC client" | Client MCC setting by scan type: Quick Insights uses `QUICKINSIGHTS_MCC_DETECTION`, `SCAN_FOR_MCC_DETECTION` or `ONBOARDING_PACKAGE_MCC_DETECTION`; Boarding and Monitoring on demand use the last two; scheduled monitoring is never an MCC scan (`MCCAdjustmentFindingService.java:62-74`) | MCC switched on in product config per account, portfolio and product |
| Specialty MCC, client has MCC | Detected code kept, compared with reported | Detected code folded into the one MCC finding per store, compared with reported |
| Specialty MCC, client has no MCC | Kept only if the code's group is flagged `isHighRiskMcc`; all other detected codes dropped | No `isHighRiskMcc` check. Whatever Core returns passes through as plain finding rows; Atlas relies on Core to send only specialty codes (UNKNOWN in Core) |
| Specialty match rule | Same code or same MCC group | Same code or same group, by group id. Each specialty code sits in its own group named "Specialty" (15 such groups), so one specialty code never matches another (`MccFindingService.java:446`) |
| "Registered" in code | `isRegistered` on the URL means the client declared the URL. MCC findings on a non-declared URL are discarded (`MCCAdjustmentFindingService.java:38-42`). The reported MCC is stored as a separate "registered" finding when it does not match detection (`createMCCRegisteredFinding`, `MCCAdjustmentLogic.java:189`) | Equivalent: Graph-discovered stores are never compared; reported MCC sits on the merchant. No separate reported-MCC finding |
| Registration-required flag (card scheme) | Not built | Not built. Draft PRD only: `is_registration_required`, raised from 21 UW-approved MCCs or registration content on a non-registration MCC |
| Prohibited flag | Not built | Not built. Draft PRD: `is_prohibited`, raised from content categories only; UW decided no MCC is prohibited on its own; client MCC blacklist is Q1 |
| License-required flag | Not built | Not built. Draft PRD: 12 UW-approved financial MCCs, built switched off pending decision |

Searches for `registration_required`, `is_prohibited`, `prohibitedMcc` and `license_required` returned nothing in either code base.

### Business rules to preserve

1. A non-MCC client still sees specialty (high-risk) MCC detections; other MCC detections are hidden from them. MV enforces this itself; Atlas depends on Core.
2. Reported MCC and mismatch only exist for MCC clients.
3. MCC is evaluated only on client-declared URLs.
4. Specialty codes match only their own code, not each other.
5. Registration and prohibition are planned as explanation flags next to the MCC (trigger, what, optional why), driven by a configuration dictionary, not by code.

### Overlap to watch

All 14 specialty codes are on the PRD registration list (21 entries). Registration adds 5262, 7800, 7801, 7802, 7994, 9406 and recreational cannabis (Canada). Whether specialty becomes the registration flag or stays separate is not stated in either source.

### Evidence gaps

- Core's rule for returning specialty MCCs when MCC is off: UNKNOWN.
- Which layer "Application" is in the PRD (Atlas services or a shared layer for Legacy and CMP): not stated; the PRD says one build serves Legacy, CMP and PayPal via GO.
- Atlas code read from a local clone dated 2026-09-06; newer remote code not checked for the flags.

### Decisions for the PM

- Should specialty MCC detection for non-MCC clients be enforced in Atlas (as MV does with `isHighRiskMcc`) instead of trusting Core? Product call.
- Should the specialty list be replaced by, or kept separate from, the registration-required flag? Product call; PRD is silent.
