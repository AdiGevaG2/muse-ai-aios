# Reverse Engineering: MCC End to End (Core, MV, Atlas)

Verified: 2026-12-03 | Mode: Quick | Sources: Core engine, MerchantView (MV), Atlas | Target: Atlas
Code read locally, read-only: `core`, `merchant-view-legacy-ec`, `unified-platform-new` (Atlas, `mlrc-analysis` tree; top-level `mlrc-finding` is an older copy). Local clone dated 2026-09-06; remote may be newer.
Docs: "PRD: MCC Registration and Prohibition Flags" (Confluence UP 4365942797, draft, 2026-11-04); "Registration and Prohibition Flags: Discovery" (CATS 4339204103).
Supersedes the merchant-level reported-MCC claims in `mcc-service-atlas-reverse-engineering.md` (older code).

## Executive Summary

- Core detects an MCC per URL and, when asked, runs its own reported vs detected check (English sites only). Both MV and Atlas then run their own comparison on top.
- MV and Atlas both take one reported MCC per URL (store). Match in both means same code or same MCC group.
- Specialty MCC: MV keeps high-risk (specialty) detections for clients without MCC; Atlas has no such rule and Core has none either, so in Atlas a non-MCC client sees specialty codes only if Core happens to return them.
- Registration-required, prohibited and license-required flags exist in no code base. They are a draft PRD, planned for an "Application" layer serving Legacy, CMP and PayPal.
- Atlas adds per-portfolio, per-product MCC switches, a one-row MCC section per store, MCC filters and an `mcc` block in the pipeline callback. MV adds analyst MCC editing and MCC export columns that Atlas lacks.

## 1. Core engine

| Topic | Behavior | Source |
|---|---|---|
| Detection | Classifier result arrives as an MCC content finding; Core's MCC plugin reads it. Two classifiers exist: generic (every category above 0) and single top category. Which one runs, confidence and 5999 handling: UNKNOWN (service outside the repo) | `DoActionMccPlugin.java:78-82`, `ClassifierType.java:30,32` |
| No detection | `MCC_NOT_FOUND` (19999) | `FindingSubType.java:1789` |
| On/off | Request carries `isMccDetectionEnabledForQI` and `isMccMismatchEnabledForQI`, both default off. Before returning, MCC findings are kept only when detection is on; the mismatch (MISCODE) finding only when mismatch is on | `ScanControllerRequest.java:36-37`, `DoActionToGrails.java:93-94,315-356` |
| Specialty codes | No special case. Nothing returns them when MCC is off. `isHighRiskMcc` absent from Core Java; legacy "High Risk MCC" category 216 commented out | `categories.json`, `FindingSubType.java:351` |
| Groups | Each category has `mccCode` and `mccGroupId`; same group = equal group id. Specialty codes are their own group (5967 → 5967) | `MccClassifierMismatch.java:41-42`, `categories.json:31636` |
| Mismatch rule | No reported: not a mismatch. Reported unknown or no group: not a mismatch. Both covered: mismatch if groups differ. Detected "unsupported" (group 101) or reported not covered vs detected covered: mismatch | `MccClassifierMismatch.java:20-50` |
| Scores | MISCODE on every checked site: 80 on mismatch, 10 otherwise | `MccPluginResponse.java:40-43` |
| Missing MCC insight | Score 100 when requested, no reported and no detected MCC, and insights output on (default off) | `MccMismatchTask.java:41-44` |
| Language | Mismatch check only for English sites; unknown language counts as non-English | `MccMismatchTask.java:32` |
| Flags | No registration, prohibited or license concept | search |

## 2. MV vs Atlas: application behavior

| Topic | MV | Atlas |
|---|---|---|
| Reported MCC | One per URL; upload column "MCC", URL API (`mcc`, 0 clears), UI dropdown. Re-import with empty cell keeps the code | One per store: create API/UI (`stores[].reportedMcc`), CSV `URL 1 MCC` to `URL 10 MCC`, store PATCH. Merchant-level `mcc`/`mccs` deprecated, only seeds empty stores. Code must be in the AMS MCC list |
| Edit effect | Changing MCC type recalculates mismatch at once | Saved "without a rescan"; verdict changes at next scan (inferred) |
| Who has MCC | Client MCC settings by scan type (Quick Insights, Boarding, Monitoring on demand). Scheduled monitoring never MCC | `mccEnabled` per portfolio and product (Onboarding, Monitoring). Portal toggle only under Onboarding |
| Which URLs | Declared ("registered") URLs only | Declared stores only; Graph-discovered never compared |
| Request to Core | By client MCC setting and scan type | Product flag on and request domains empty or include MCC |
| Comparison | Detected vs reported; mismatch = different group, MCC clients only | Five states: MATCH, MISMATCH, NO_REPORTED_MCC, NO_DETECTED_MCC, PROCESSING_FAILURE. Same code or same group by id; generic codes ignored |
| Findings | Separate Detected, Reported, Reported-and-Detected ("Verified") and Mismatch (MISCODE) findings | One MCC finding per store and product, in the predicted code's category, for MATCH, MISMATCH, NO_REPORTED_MCC. Newer finding supersedes older |
| MCC off | Detections dropped except high-risk (specialty) codes | No comparison, no MCC section; Core's per-URL MCC findings pass through as plain finding rows. Existing MCC findings stay (inferred) |
| Specialty | `isHighRiskMcc` keeps specialty detections for non-MCC clients; risk matrix and filter merge high-risk groups into one. Specialty group text cites Visa VIRP and Mastercard MRP (display only) | `isHighRiskMcc` on the category catalogue, read nowhere. "Specialty" is a name shared by 15 group ids; each specialty code matches only itself |
| What the user sees | MCC row above findings; evidence dialog: Match/Mismatch banner, Detected, Reported, group name, description and codes | Store MCC section: Predicted, Reported, Match, Severity, Risk, Decision. Evidence popup: outcome, Predicted and Reported cards with risk tag and group codes |
| List and filters | Category filter with merged high-risk group | Merchant row shows code; drawer shows first store's code "+N". Filters: MCC result, predicted, reported (analysts: reported only) |
| API / callback | Findings API `mccReported`, `mccActual`; gateway `reportedMccId` per URL | Pipeline callback `mcc` block: state, reported (code, group, names), detected[] with match. Scheduled per-store callback has no MCC |
| Exports | Columns: MCC Reported, Reported Group, Detected, Detected Group, MCC Type | UNKNOWN (`ufp-report` not in checkout) |
| Analyst actions | Add a manual MCC only when none detected; switch type between Reported and Reported-and-Detected (not during mismatch); cannot delete system MCC findings | Customer decision (To Review, In Progress, Risk, No Risk); analyst false-positive flag. No override of the detected code |
| Risk | Reported MCC sent to the external risk engine; client severity per MCC category and MISCODE. Weighting UNKNOWN | MCC finding scores like any finding at its category's risk level; no MATCH vs MISMATCH difference (inferred) |
| Registration / prohibited / license flags | None | None. Draft PRD only |

## 3. Planned: Registration and Prohibition Flags (draft PRD)

- `is_registration_required`: 21 UW-approved entries (all 14 specialty codes plus 5262, 7800, 7801, 7802, 7994, 9406, cannabis Canada), or registration content on a non-registration MCC.
- `is_prohibited`: content categories only; UW decided no MCC is prohibited on its own. Client MCC blacklist in Q1.
- License required: 12 financial MCCs, built switched off pending decision.
- Computed in "Application" from a configuration dictionary, shown next to the MCC with trigger, what and optional why. Open decision on "potentially illegal" activity.

## Business Rules to Preserve

1. One reported MCC per URL or store.
2. Match = same code or same MCC group; specialty codes match only themselves.
3. MCC runs only on client-declared URLs.
4. Generic codes do not count as a detection in Atlas.
5. A non-MCC client still sees specialty detections (MV rule; Atlas relies on Core).
6. Reported MCC and mismatch exist only for MCC clients.
7. A cleared or superseded MCC result stops counting toward risk.

## Gaps (Atlas vs MV)

- No Atlas rule keeping specialty detections for non-MCC clients.
- No analyst way to correct the detected code or add a manual MCC.
- Reported-MCC edit does not recompare until the next scan (inferred).
- MCC in exports and reports: UNKNOWN.
- No MCC switch for Monitoring in the portal settings screen.

## Decisions for the PM

- Should Atlas enforce specialty detection for non-MCC clients itself, as MV does?
- Should the specialty list become the registration-required flag or stay separate?
- Should a MATCH on a high-risk code still raise store risk?
- Should a reported-MCC edit trigger a recompare without a rescan?

## Evidence Gaps

- Core classifier service (confidence, multiple codes, 5999): outside the repo.
- Core scan-type gating of the MCC filter (`removeMccForQi`): inferred Quick Insights only.
- MV risk-engine weighting; Atlas risk weights (only MCC-specific path read).
- How Atlas keeps an MCC decision across scans when the predicted code changes.
- Which MV groups have `isHighRiskMcc` set in data.

## Which Core each platform uses (2026-12-03)

- Same Core. MV production sends scans to `core-prod-highpri-input-topic` (`merv-services/values.yaml:92`). Atlas production sends to the same topic plus `core-prod-fast-onboarding-gateway-input` (`mlrc-infra/mlrc-analysis/.../prod/values-sender.yaml:9`).
- Atlas can route an account's store scans to other topics (`storeAnalysisTopics`, set per account and copied to each product; `PortfolioService.java:172-190`). Which production accounts override the default: UNKNOWN.
- MCC differences therefore come from what each platform asks Core for and how it handles the result, not from a different Core.

## Who can act on an MCC finding (2026-12-03)

| Action | MV internal analyst (auditor role) | MV client user | Atlas internal analyst (analyst view) | Atlas client user, incl. the client's analyst |
|---|---|---|---|---|
| Add a manual MCC (only when none detected) | Yes | No | No | No |
| Change MCC type (Reported / Reported-and-Detected), recalculates mismatch | Yes | No | No | No |
| Delete an MCC finding (not system ones) | Yes | No | No | No |
| Mark false positive with reason | Not checked | Not checked | Yes | No |
| Set decision (To Review, In Progress, Risk, No Risk) | Not checked | Not checked | Read-only | Yes |
| Add a note | Not checked | Yes (client user role) | Not checked | Not checked |
| Correct the detected code | Via MCC type and manual MCC | No | No | No |

Sources: MV `FindingApiController.groovy` (`updateFindingMccType`, `save`, `delete` limited to super admin and auditor roles; `addNote` open to client users). Atlas `MccFindingsTable.tsx:36,114` and `useAnalystView.ts:17-36`: analyst view = analyst-review permission on a portfolio with Analyst Review switched on; everyone else gets the client view.

## Mismatch risk and MCC history in MV (2026-12-03)

- Mismatch risk: MV has it. The mismatch is its own finding type (MCC_MISCODE) that the client gives a severity in the risk matrix ("Show MCCs" toggle); it feeds URL and merchant risk through the external risk engine (weighting UNKNOWN). Atlas has no separate mismatch risk: the MCC finding scores at the predicted code's category risk, the same for match and mismatch (inferred).
- MCC history: no MCC history screen in MV. MV has a generic per-finding log (`FindingApiController.findingHistory`, client and admin roles) that also covers MCC findings. Changes to the reported MCC are not logged (none found). A separate legacy MCC Service API `/mcc/history/merchant` exists (Jira G2GBX-110, G2GBX-113, Done, epic G2GBX-9 "Global Boarding X - Legacy Dependencies"); its code is not in the local repos and it is not used by the MV UI (none found).
- Mismatch risk mechanism (PM definition, 2026-12-03): a risk for the mismatch itself, separate from the predicted code's risk level. MV has it as the MCC Mismatch finding with its own client-set severity; the value is fixed per client and does not depend on how far apart the two codes are (none found). Atlas had it in older code (MCC Mismatch finding, category 76, adding its own level) and retired it in `MccFindingService`; today only the predicted code's level counts.
