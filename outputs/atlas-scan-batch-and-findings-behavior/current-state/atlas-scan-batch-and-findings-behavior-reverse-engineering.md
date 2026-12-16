# Reverse Engineering: Atlas scan batches and findings behavior

Mode: Quick. Source and target: Atlas (unified-platform-new, mlrc-analysis, mlrc-finding, mlrc-notification). Branch/commit not recorded; local clones read without fetching, so freshness is unverified.
ASSUMED: "batch / scans / findiing behaviour" means how a scan run is identified, tracked and reported, and how findings and callbacks relate to it. Output folder name derived from the feature.

## Executive Summary
- A batch ID names one scan run for one portfolio and one product. Every store scanned in that run carries it.
- Atlas tracks each run in a batch ledger: expected merchants, dispatched and completed scan requests, run state. Clients can read progress by API.
- Scheduled monitoring derives the batch ID from portfolio, product and scheduled time, so a retried fire does not repeat the run or its paid scans.
- Findings are saved per scan response; each saved response counts as one completed request in the run.
- The client callback sent when a merchant's scan finishes is sent once per batch, merchant and product. The per-store findings callback sent by the scheduled flow carries no batch ID.

## Current Behavior by Platform (Atlas)
**Run lifecycle**
1. Scheduled fire: the account splitter lists the portfolio's merchants and starts a run with the expected merchant count.
2. Merchant splitter declares how many analysis requests each merchant produces (zero allowed). The sender declares which scan topics each request goes to, before sending.
3. Findings service saves each scan response and reports it complete. About 29% of responses have no findings (comment in source).
4. The run is COMPLETED when every expected merchant reached a terminal outcome, including runs that scanned nothing.
5. A later fire for the same portfolio and product marks the earlier unfinished run SUPERSEDED. Scans already queued cannot be recalled, so a superseded run still runs and still costs.

**Progress reads (API, per account):** scan progress for a portfolio and product; latest completed run; list of runs; progress by batch ID; per-merchant progress in a batch; scan dates for a list of merchants in a batch; WebID status for a merchant.
Progress shows state, expected and done merchants, skipped merchants, requests dispatched and completed, and a percentage. The percentage is empty when the run has no merchants. A run can show COMPLETED at 999/1000 for one poll.

**Release:** a team lead pressing Release on a portfolio starts release events on the active run; the ledger counts merchants released or with nothing pending.

**Callbacks**
- Scan-completed callback: one per batch, merchant and product; repeats are skipped. Detail level follows the client's setting for the portfolio; it falls back to metadata-only when store detail cannot be read (ticket TH-1513 in source).
- Store findings callback (scheduled flow): batch ID is set to empty in the mapper. The external API spec describes `batchId` as absent when the store was not scanned in a batch.

## Business Rules to Preserve
1. One batch ID = one run for one portfolio and product (account splitter).
2. A batch ID supplied by the caller is used as given.
3. Without one, the ID derives from portfolio, product and scheduled time; same fire gives same ID.
4. One fire is one run however many services are due on it.
5. A run with no merchants is complete immediately and shows no percentage.
6. Completion needs expected counts at both fan-out levels (merchant to requests, request to topics).
7. A request that produces no scan (disabled product or empty topic override) is closed as NOT_DISPATCHED and counts toward completion.
8. A newer fire supersedes an unfinished run; its scans still run.
9. Progress counters are a cache; rows are the record. Counters can lag by one.
10. Scan-completed callback is sent once per batch, merchant and product.
11. Callback detail level is per client and portfolio.
12. Ledger holds IDs and counts only, no finding content; rows expire after a retention period (value not read).

## Target Platform: What Already Exists
All of the above is live in Atlas. The ledger was built under ticket RT-1466.

## Gaps
- Store findings callback from the scheduled flow has no batch ID, so a client cannot group those findings by run. Unknown whether the on-demand or merchant-upsert flow sets it (not read).
- Schedules created before RT-1466 have no scheduled time: they get a random batch ID and a retry repeats the run and its paid scans until the portfolio is saved again.
- A run has no stored "stalled" state; staleness is derived from last-progress time (source comment).

## Rescan Behavior (code, mlrc-analysis/mlrc-finding, develop, local clone 2026-11-25)
- A finding is one row per store, product, evidence and category. When a scan returns it again, the row is overwritten: `batchId` becomes the new batch, `requestId` the new request, `lastModifyDate` the write time (FindingV2Mapper, FindingConsumerMapper, FindingV2TableRepository.save).
- The finding row has no first batch. BI's `first_batch_id` is derived from the earliest version.
- A scan that returns no findings writes nothing: the handler stops before saving (FindingRecordHandler, empty-findings return).
- A scan that returns other findings writes only those. A finding it did not return keeps its old row, still open.
- No code path read closes a finding because a rescan did not return it. The exception is the MCC finding, which a new MCC verdict retires.
- `active` means the finding's category is valid in the account's category settings. It does not mean the finding was detected again (FindingExtractorService).
- For review-managed Monitoring portfolios, a scan's findings are saved as drafts and reach the customer table only on release.
- So when a rescan writes nothing for an open finding, either the scan did not return that finding, the scan was held for review, or the request was never answered. "Still found" is not what the code records.
- The scanning engine (core repo, local clone 2026-11-18) sends the full result of each scan: every keyword match found on that scan, or an empty result when there are none (MKVOutputAdapterCoreProcessor). No comparison with earlier scans was found in the scan-processing modules searched; ScanCompare is an offline evaluation tool, not part of the live path.
- If the engine fails to store a scan's findings file, it sends an empty result, which Atlas treats as a scan with no findings.
- Conclusion: when a rescan writes nothing for an open finding, the rescan did not detect it (or failed, was held for review, or was never answered). Atlas still shows the finding as open.
- Caveat: the archived standalone mlrc-finding clone (last commit 2026-10-04) has no batch stamp on findings; the monorepo copy does.

## Data Lake (BI, ATLAS_DATALAKE.MLRC_GOLD)
Clients cannot see this in Atlas; it is for internal analysis.
- The data lake has findings from about May 2026, risk and status from 2026-08-09, scans from 2026-09-29, a finding's batch from 2026-10-07, and cadence from 2026-10-20 (MLRC - Example queries).
- From 2026-10-07 a finding carries `first_batch_id`, the batch that first raised it, and `batch_id`, which moves to the latest rescan. Joining to `rpt_mlrc_scan` or `rpt_mlrc_batch` gives the scan date (MLRC - Example queries).
- Before 2026-10-07, the finding history shows what changed and when, but not which batch did it. BI and the PM agreed to accept this limit (Milestone 3 Review).
- `rpt_mlrc_finding_batch` lists every batch a finding appeared in, one row per finding per batch. `was_written_by_batch` false marks a rescan of the store that wrote nothing while the finding was open. BI infers that the finding was still present; the source does not record it (Milestone 3 Review).
- `rpt_mlrc_finding_batch` and the other Milestone 3 tables are built and tested but not merged or scheduled in production, so they are not ready to report on (Milestone 3 Review, 2026-12-08).
- `released_at` on a batch is empty for almost every batch, because only findings held for analyst review get an explicit release. Store and merchant release times are filled (MLRC - Example queries).
- Since 2026-12-01 a finding can be hard-deleted (seen in one account). The history keeps the deleted version as its last row. Nobody has said whether this is intended (Milestone 3 Review).

## Conflicts / Product Decisions
- Whether the store findings callback should carry the batch ID. Evidence: spec says it is sometimes present; the scheduled mapper never sets it.
- Whether a superseded run should stop queued scans (today it cannot).
- Whether a rescan that wrote nothing means the finding was still found. `rpt_mlrc_finding_batch` assumes yes; Milestone 3 Review lists this as a question for the PM. Code shows the opposite: nothing written means the rescan did not detect the finding, while Atlas keeps it open. A related product decision: should a finding that a rescan no longer detects stay open?

## Evidence Gaps
- Where progress is shown in the UI (not read).
- Finding status handling (mlrc-status) and finding record shape (mlrc-finding internals).
- Merchant bulk upload batch IDs: files exist in mlrc-merchant, not read.
- What `first_visible_at` means exactly: not defined on the pages read.
- Retention duration, run-stale threshold, and the "release sequence" rules.

## Sources
mlrc-analysis/mlrc-scan: account-splitter (AccountSplitterService.resolveBatchId), batch-ledger (BatchLedgerItem, RunState, AnalysisRequestState, BatchLedgerController, RunProgressDto), contract/sqs (BatchLedgerEvent, BatchLedgerEventType), sender (BatchIdConverter); mlrc-notification/callback-processor (ScanCompletedConsumer, StoreCallbackMapper, ReleaseCallbackDeduplicator); outputs/api-atlas/atlas-external-api.json (FindingsDiscoveredCallback); mlrc-finding (FindingEntityV2, FindingMessageMapper, FindingSenderService); Confluence BA space: MLRC - Example queries (4204658694, v5, 2026-11-30), Milestone 3 Review: Portfolio Contents Over Time (4484071425, v1, 2026-12-08).
