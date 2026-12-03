# MCP Query Patterns

Per-source mechanics for `/baseline-data`. Project IDs, endpoints, and readiness
come from `domains/<domain>/config.json` → `tools`.

MCP tool schemas are deferred: search for the tool you need rather than assuming
a name. `ToolSearch` with `+mixpanel query`, `+coralogix dataprime`, etc.

## Query discipline (all sources)

Every query specifies four things. Missing any one means it is underspecified —
tighten before running:

- **Behavior** — the event, action, or signal
- **Population** — which users or services, and the filter that defines them
- **Timeframe** — an explicit window with real dates, never "recently"
- **Output** — funnel, retention, segmentation, count, or time series

Record each figure with its query and window. A number without them cannot be
re-derived, which defeats the point of a baseline.

## Mixpanel — product and funnel metrics

- Call `Get-Business-Context` first in a new conversation. It resolves project
  nicknames, internal acronyms, and which events actually matter. Skipping it
  causes wrong-project picks and wasted calls.
- List available events and properties before querying. Never assume a name; an
  unconfirmed event is not a fact.
- Apply the customer-only filter by default (`config.json` →
  `mixpanel.customer_filter`, currently `is_customer = true`). Say so explicitly
  when you deliberately query all traffic.
- Typical pulls: coverage (accounts with ≥1 tracked interaction), usage volume,
  funnel conversion by step, drop-off %, segmentation by client or cohort.
- Break funnels down by platform, channel, or cohort. Separate paid from free in
  retention. Aggregate-only figures hide what you are looking for.
- Scope limit worth stating in artifacts: Mixpanel covers instrumented UI
  surfaces only. Legacy or UP-native surfaces without events return nothing —
  that is a coverage gap, not a zero.

### MerchantView client usage: events and counting rules

Confirmed by the analytics owner (Dec 2026, JPMC and FFB review). These are MerchantView events in Mixpanel project 2040581, not the Atlas project (3482888). Use these names; do not invent others.

| Capability | Source and event | Rule |
|---|---|---|
| Search for a merchant | Mixpanel `findings_merchant_search` | Count this event only, no extra events or logic. Analytics owner sees JPMC 1,907, FFB 1,965. Our earlier figures were higher and the extra logic behind them is unknown; re-pull with this event alone. |
| Network evidence | Mixpanel `findings_grid_domain_expand`, `is_registered = false` | Times an unreported URL was expanded to view its findings. |
| Reports and file downloads | Mixpanel `files_download` | Only this event. JPMC 86, FFB 45. |
| Open the merchant's website from findings | Mixpanel `findings_grid_openweb` | JPMC 1,126. |
| Findings and scan history | Mixpanel `findings_history_page` | Clicks. JPMC 165. Otherwise internal analysts only; do not claim it for clients without this event. |
| Deboard | Looker (not Mixpanel) | Business definition: deboarded plus paused merchants, both no longer monitored, whether or not done in the UI. Last 6 complete months. JPMC 26,273, FFB 4,678. |
| WebID scans (JPMC) | Looker | Merchants scanned with WebID in the last 6 months: 26,747. |
| Disputes | Mixpanel `findings_grid_dispute` (modal opened), `_submit`, `_cancel`, `_withdraw` | Never report "opened" (232 for JPMC): it is the dispute modal opening, not a dispute in the queue. "Submitted" (56) counts submit clicks, so repeats inflate it. Report 56 as an upper bound ("56 or fewer") and confirm the true count with Support. |
| Add or remove merchants in bulk | Mixpanel `add_merchant_bulk`, `add_merchant_bulk_confirm`, `remove_merchant_bulk` | Counts UI actions only, not all additions or removals in the system. State this beside the figure. |

Open, no event confirmed: "View all findings for a site" and "Go from the portfolio list to findings" (ask the analytics owner which event each is; the owner's wording for network evidence was `finding_grid_domain_expand`, the real event is `findings_grid_domain_expand`). "Findings Summary page" has no Atlas equivalent; it is an MerchantView tab. Do not report it as an Atlas capability.

Rules:
- Mixpanel counts events, not unique actions. Say "clicks" or "events", never "disputes" or "merchants", unless the event is one per unit.
- Deboard and WebID come from Looker. Pull them from Looker, never approximate from Mixpanel.
- Before reporting any capability count, check it against this table. If it differs from an earlier pull, the table wins; say what changed.

## Coralogix — error and performance signals

- Send `mcp-version: v2`. Region endpoint from config; OAuth or API key from the
  environment, never from a repo file or chat.
- Log queries run against **archive** storage, not frequent-search-only tiers.
- **One active connection at a time** — do not run parallel Coralogix pulls.
- DataPrime is the query language; `query_dataprime` for logs,
  `query_promql_instant` / `query_promql_range` for metrics.
- Typical pulls: error rate by service, p95/p99 latency on the relevant route,
  failure counts on the flow the feature touches.
- Use `get_datetime` for the current time rather than assuming it — windows must
  be absolute in the recorded query.

## Looker — business and warehouse metrics

**Not connected via MCP.** Use the REST API path in SKILL.md § Sources. Deboard and WebID counts live here.

When a figure genuinely needs Looker:
1. Say which figure and why Mixpanel or Coralogix cannot supply it.
2. Record it as `Not available - Looker not connected` in the baseline.
3. Do not approximate it from another source. A product metric and a warehouse
   metric that "look similar" are different numbers, and substituting one for
   the other silently corrupts the baseline.

To enable: see `connect-looker.md`. Google publishes an official MCP server
built into hosted Looker instances; setup is `claude mcp add --transport http`
plus a browser OAuth the user runs themselves.

## Readiness

`config.json` keeps every integration `UNVERIFIED` until a real runtime query
succeeds. Promote to `VERIFIED_READ` only for the capability actually tested —
a successful read does not verify write access, and a successful Mixpanel call
says nothing about Coralogix.

If a call fails, report the failure and the readiness state. Never fall back to
an estimate.
