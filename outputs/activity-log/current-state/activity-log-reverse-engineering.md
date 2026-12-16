# Reverse Engineering: Atlas Activity Log and scan findings

Scope (derived): feature = Activity Log; source = Atlas (no legacy product compared); target = Atlas; Quick.
Evidence: `atlas-platform/marketview-portal` (last commit 2026-12-01), `ufp-audit-trail` (2026-12-01, `docs/audit-event-contract.md`), `ufp-backend` `ActivityLogController`. No Confluence/Jira check was run.

## Question
Will the Activity Log hold and list the findings/violations (evidence) found in a scan?

## Executive Summary
- **No, not as a list of findings.** The log records events about a finding (created, status changed, reactivated, removed, evidence refreshed). It does not store or show the finding's violation text or evidence. Fact: the contract's `finding.created`, `finding.evidence_refreshed` and `finding.removed` carry no `changes` of evidence content (`finding.removed` carries only `active` true to false).
- **It does record that a scan produced or touched a finding.** `finding.created` (a scan wrote a new finding), `finding.reactivated`, `finding.evidence_refreshed` (a new scan wrote new evidence), `finding.reconfirmed` and `finding.removed` ("Finding removed by scan"). They show as "scan" events on the timeline.
- **No scan-level entry exists.** No event type says "scan ran" or "scan found N findings". Scans appear only through their effect on one finding.
- **The log is per subject, not per scan.** One timeline per merchant or per finding row (one category on one store). A merchant timeline does not include its findings' events.
- **Entry point today is the merchant drawer only** (`merchant_drawer_kebab`), at merchant level. Code types allow url and finding levels; the only wired opener found is the merchant one.
- **Evidence actions are logged, not evidence.** `evidence.downloaded` and `evidence.screenshot_uncensored` record that a user acted on evidence.

## Current Behavior
| What | Behavior | Source |
|---|---|---|
| Read | `GET /v1/activity-log` returns one subject's events, newest first, paged | `ActivityLogController`, `ufp-audit-trail` README |
| Subjects | Merchant, or finding row (category on a store) | contract, Subject |
| Finding events from scans | Inferred from the change stream of the `finding-v2` table | contract, Finding events |
| Entry text | actor, each change (e.g. "To Review → Risk"), detail | `activityLogEntryText.ts` |
| `finding.removed` | "removed by scan"; `active` true to false, shown as Active/Removed | contract line 124, `activityLogEntryText.ts` |

## Business Rules to Preserve
1. A finding event is written when its stored row changes, not when a scan runs (contract, Finding events).
2. A finding row with `active` false on insert produces no event (category off for the account).
3. If one change both reactivates and refreshes evidence, only `finding.reactivated` is stored.
4. A merchant log never includes its findings' events; a finding log never includes its merchant's.
5. A category action writes one status for each member finding, and all events go to the one category-group subject.
6. A URL snooze produces one `snooze.cascaded` on each listed category, not one per finding.

## Target Platform: What Already Exists
Atlas is the target and the source. The log, audit service, event catalog and UI exist. Event types marked Milestone "—" in the contract (`finding.reconfirmed`, `finding.evidence_refreshed`, `finding.removed`, evidence events) are proposed in the portal registry ("the contract does not list yet"); the registry comment says producers adopt them later. Whether each is produced today: Unknown (producer code not checked).

## Gaps
- No stored violation text or evidence content in the log; the evidence stays on the finding.
- No scan-run event, no per-scan findings list.
- Finding-level and URL-level log entry points not confirmed in the UI.

## Conflicts / Product Decisions
- **Decision:** should the log answer "what did this scan find?" (a scan-level entry listing findings) or stay a record of changes per finding? Recommendation: keep per-finding events; scan-level listing belongs to scan history, not the audit log. PM call.

## Evidence Gaps
- Which of the "—" milestone events are produced in production: `UNKNOWN`.
- Finding-level opener in the UI: `UNKNOWN` (only merchant drawer found).
- Confluence/Jira intent for the Activity Log: not checked (Quick).
