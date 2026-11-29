# Existing Merchant Management Functional API — Mini PRD

**Status** Draft for review

## Summary

Expose the existing merchant management workflows through an Atlas API. Authorized callers can read a merchant's portfolio state, record decisions, manage monitoring and portfolio membership, request scans, and read activity history. API actions follow the same permissions and business rules as the Atlas UI.

## Background

Atlas stores one merchant record per organization. Profile details are shared across that organization's portfolios, while decision status, monitoring, and risk level belong to each portfolio assignment. Atlas shows risk level only per portfolio, never one risk level for the merchant across portfolios. The feature adds portfolio-level decisions and scan controls. Every action applies to one portfolio, for any caller, including org admins. [Current ownership and status model](../current-state/merchant-ownership-and-status-reverse-engineering.md)

## Objective

Let authorized callers complete and verify the existing merchant workflows through the API. Release gates are full coverage of the behaviors below in API acceptance checks and zero unauthorized state changes or data disclosures in cross-portfolio and cross-organization checks.

## Users and value

| User | Job and current workflow | Value from the API |
| --- | --- | --- |
| Risk analysts and risk managers with portfolio access | Review a merchant, record a decision, and check or request scans. Today they work from the Atlas merchant page and may ask support for a scan. | Callers acting within their permissions can complete the workflow and verify the outcome for the intended portfolio. |
| Org admins | Follow merchant decisions across portfolios. Today they work from Atlas and check portfolio state and history there. | Callers acting with org admin permissions can act in each portfolio they have permission for, one portfolio per request. |

## Functional requirements

| Capability | Required behavior |
| --- | --- |
| Read merchant state | Read an existing merchant by its client merchant key within the organization. Return accessible portfolio assignments with decision status, scan type, membership state, monitoring state, eligible actions and services, scan progress, and next scheduled scan per service when monitoring is on. Expose eligible destination portfolios and their service settings. |
| Record a decision | Set a decision in one portfolio. Reject only where the merchant's scan type in the portfolio is Onboarding, and terminate only where it is Monitoring. Accept optional notes for either action. Both actions turn off monitoring for the affected assignment. Changing a Rejected or Terminated decision preserves the earlier decision in history and leaves monitoring off. Approval preserves the current monitoring state. |
| Manage monitoring | Turn on monitoring where the portfolio has monitoring services and the merchant is not Rejected or Terminated there. Turn off monitoring after first results arrive. Monitoring changes preserve the decision and earlier scan results. Turning monitoring on uses the portfolio's next scheduled cycle for each service. |
| Request and read scans | Request an ad-hoc scan for one or more enabled Onboarding or Monitoring services. Block requests while Awaiting Results. Expose progress and results in the portfolio where the scan ran. |
| Manage portfolio membership | Add or re-add an existing merchant to one authorized portfolio per request. Block adding or uploading a merchant already in the portfolio. Allow adding or uploading a merchant that is in another portfolio of the organization. Allow adding or uploading a merchant removed from the portfolio, which adds it back with its earlier scans in that portfolio. The merchant is Awaiting Results there until its first scan results arrive, then To Review. Onboarding starts a one-time scan at once. Monitoring uses the next cycle, and falls back to Onboarding where monitoring services are unavailable. Removing a merchant stops monitoring in the selected portfolio. The merchant is not returned for that portfolio, and its scans there are saved. At least one active assignment must remain. |
| Read history and trigger notifications | Return immutable activity entries newest first, limited to accessible portfolios. Record each affected portfolio, action, actor, time, and applicable status changes and notes. Send one org-admin email per decision change to Rejected or Terminated, naming the changed portfolio and all associated portfolios. |

The API uses the same status names as the UI: Awaiting Results, To Review, Under Review, Approved, Rejected, and Terminated. The API status In Process changes to Under Review. A Rejected or Terminated merchant can change to To Review, Under Review, or Approved. In the portfolio where a merchant is Rejected or Terminated, the API blocks finding decisions, URL ignores, comments, disputes, and snoozes, as the UI does, and allows status changes and ad-hoc scans. The org admin status indication is not in the API. Atlas sets Awaiting Results when a merchant is added to a portfolio, with Onboarding or Monitoring, and moves it to To Review when its first scan results arrive there. If the scan fails or never returns, the merchant stays Awaiting Results until scan results arrive. A finding whose finding ID was found in an earlier scan is not new. Later scheduled or ad-hoc scans with a new risk finding return Approved or Under Review to To Review in the scanned portfolio. Awaiting Results is system-set and blocks manual decisions, turning off monitoring, and ad-hoc scans. A merchant removed from a portfolio is not returned for that portfolio. Its scans there are saved and return when it is added back. [Merchant status per portfolio](existing-merchant-management-merchant-status-per-portfolio-mini-prd.md), [Ad-hoc scans and merchant page tabs](existing-merchant-management-ad-hoc-scans-and-merchant-tabs-mini-prd.md), [Portfolio management](existing-merchant-management-manage-a-merchant-across-portfolios-mini-prd.md), [Org admin email](existing-merchant-management-org-admin-email-on-rejected-or-terminated-mini-prd.md)

## Release acceptance

- A portfolio caller approves a merchant in A and turns monitoring on separately. The decision, monitoring, and history in B remain as they were, and a caller without access to B cannot read or change B.
- An org admin terminates a merchant in portfolio A. Monitoring stops in A, the change is logged, one email names portfolio A, and the merchant's decision and monitoring in its other portfolios do not change.
- A caller adds an existing merchant to a portfolio, requests an eligible ad-hoc scan, reads its results, and removes the assignment. The merchant is then not returned for that portfolio, and no scans can be requested there until it is re-added.

## Open decisions

- Confirm whether the first consumers are Atlas clients, customer integrations, or both. Define how integration credentials map to portfolio permissions and the audit actor.
- Can Atlas return the next scheduled scan date per service?
