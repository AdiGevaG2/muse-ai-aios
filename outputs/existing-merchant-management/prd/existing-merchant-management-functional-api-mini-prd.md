# Existing Merchant Management Functional API — Mini PRD

**Status** Draft for review

## Summary

Expose the existing merchant management workflows through an Atlas API. Authorized callers can read a merchant's portfolio state, record decisions, manage monitoring and portfolio membership, request scans, and read activity history. API actions follow the same permissions and business rules as the Atlas UI.

## Background

Atlas stores one merchant record per organization. Profile details are shared across that organization's portfolios, while decision status, monitoring, and risk level belong to each portfolio assignment. Atlas shows risk level only per portfolio, never one risk level for the merchant across portfolios. The feature adds portfolio-level decisions and scan controls, plus organization-wide actions for org admins. [Current ownership and status model](../current-state/merchant-ownership-and-status-reverse-engineering.md)

## Objective

Let authorized callers complete and verify the existing merchant workflows through the API. Release gates are full coverage of the behaviors below in API acceptance checks and zero unauthorized state changes or data disclosures in cross-portfolio and cross-organization checks.

## Users and value

| User | Job and current workflow | Value from the API |
| --- | --- | --- |
| Risk analysts and risk managers with portfolio access | Review a merchant, record a decision, and check or request scans. Today they work from the Atlas merchant page and may ask support for a scan. | Callers acting within their permissions can complete the workflow and verify the outcome for the intended portfolio. |
| Org admins | Coordinate a merchant decision across portfolios or stop work with the merchant across the organization. Today they work from Atlas and check portfolio state and history there. | Callers acting with org admin permissions can apply the intended scope in one request and see which portfolios changed. |

## Functional requirements

| Capability | Required behavior |
| --- | --- |
| Read merchant state | Read an existing merchant by its client merchant key within the organization. Return accessible portfolio assignments with decision status, membership state, monitoring state, eligible actions and services, scan progress, and next scheduled scan per service when monitoring is on. Expose eligible destination portfolios and their service settings. |
| Record a decision | Set a decision in one portfolio. An org admin can target one portfolio or every active assignment. Reject only where the merchant has never been approved and terminate only where it has previously been approved. Accept optional notes for either action. Both actions turn off monitoring for the affected assignment. Changing a Rejected or Terminated decision preserves the earlier decision in history and leaves monitoring off. Approval preserves the current monitoring state. |
| Manage monitoring | Turn on or resume monitoring where the assignment is eligible and the portfolio has monitoring services. Pause monitoring after first results arrive. Monitoring changes preserve the decision and earlier scan results. Resuming uses the portfolio's next scheduled cycle for each service. |
| Request and read scans | Request an ad-hoc scan for one or more enabled Onboarding or Monitoring services. Block requests while Awaiting Results or during a scheduled scan. Block a duplicate scan for a service already running ad hoc and allow requests for other eligible services. Expose progress and results in the portfolio where the scan ran. |
| Manage portfolio membership | Add or re-add an existing merchant to authorized portfolios as To Review. Onboarding starts a one-time scan. Monitoring uses the next cycle and falls back to Onboarding where monitoring services are unavailable. Removing a merchant stops monitoring in the selected portfolio and preserves read-only history. Org admins can remove from several portfolios in one action. At least one active assignment must remain. |
| Deactivate a merchant | Allow org admins to make the merchant Inactive and read-only across the organization. Stop monitoring in every portfolio and preserve merchant details and history. |
| Read history and trigger notifications | Return immutable activity entries newest first, limited to accessible portfolios. Record each affected portfolio, action, actor, time, and applicable status changes and notes. Preserve the org-admin status indication for Approved, Rejected, and Terminated. Send one org-admin email per action that changes a decision to Rejected or Terminated, naming the changed portfolios and all associated portfolios. |

Atlas moves Awaiting Results to To Review when first scan results arrive. Later scheduled or ad-hoc scans with a new risk finding return Approved or Under Review to To Review in the scanned portfolio. Awaiting Results is system-set and blocks manual decisions, monitoring pauses, and ad-hoc scans. Removed and Inactive records remain readable to authorized callers. [Status and monitoring](existing-merchant-management-merchant-status-and-monitoring-per-portfolio-mini-prd.md), [Portfolio management](existing-merchant-management-manage-a-merchant-across-portfolios-mini-prd.md), [Org admin email](existing-merchant-management-org-admin-email-on-rejected-or-terminated-mini-prd.md)

## Release acceptance

- A portfolio caller approves a merchant in A and turns monitoring on separately. The decision, monitoring, and history in B remain as they were, and a caller without access to B cannot read or change B.
- An org admin terminates a merchant across portfolios with eligible assignments and one already terminated. The response identifies which assignments changed, monitoring stops there, each change is logged, and one email names the changed portfolios.
- A caller adds an existing merchant to a portfolio, requests an eligible ad-hoc scan, reads its results, and removes the assignment. The assignment remains readable with its history and blocks further scans until re-added.
- An org admin deactivates a merchant. Each portfolio retains readable history, future scheduled scans stop, and further merchant management actions are blocked.

## Open decisions

- Confirm whether the first consumers are Atlas clients, customer integrations, or both. Define how integration credentials map to portfolio permissions and the audit actor.
- Decide how a multi-portfolio request behaves when some targets are ineligible or fail, including retry behavior and how the response reports each outcome.
- Confirm how existing approval history determines Reject or Terminate eligibility, and whether Atlas can return the next scheduled scan date per service.
