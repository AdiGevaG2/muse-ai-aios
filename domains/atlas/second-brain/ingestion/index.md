# Wiki Index — atlas

What pages exist, so the agent navigates instead of re-reading everything.
Updated on every ingest.

## Concepts
- [[network-intelligence]] — risk lives in connections between entities, not in
  any single record; the shared premise under both G2RS solution sheets.
- [[crawler-capability-gaps]] — what the crawling estate cannot do today
  (JS rendering, change detection, MCC accuracy, login-gated content), and the
  MasterCard rule change pulling those gaps forward.
- [[mcc-risk-scoring]] — Core's design for reported-vs-predicted MCC: seven
  verdicts, two risk axes, specialty overlay, and a finalize step that doubles
  as the training loop. Documented design; the Python is unread.
- [[mcc-grouping-taxonomy]] — the reference data underneath that scoring: 39
  business-equivalence groups, ~18 risky codes held alone, gambling folded into
  one. Groups answer "same business?", per-MCC tiers answer "how risky?".
  Full code-to-group membership now held; carries a `Group Risk` conflict.

- [[cross-portfolio-merchant-decision-scope]] - should Approved, Rejected, or
  Terminated apply org-wide or per portfolio; manager's jurisdiction, vertical,
  and Intuit product-line cases, and the missing identity layer question.
- [[finding-disputes]] - Support reviews disputes, 5-day first response; bulk
  dispute max 100 findings, one merchant each, each finding decided alone.
  Only internal analysts mark false positives; clients dispute or mark No Risk.

## Entities

### EverC
- [[merchantview]] — EverC's founding product: merchant-level risk from a URL.
  Monthly monitoring, two configuration layers, reported/unreported findings.
  Also the name on G2RS collateral — see the collision note on the page.
- [[marketview]] — product-level classification for marketplaces. Millions of
  items/day, red/yellow/green/blue, precision-optimized.
- [[smartscan]] — proactive agentic scan; a risk-area sampler, not exhaustive.

### G2RS
- [[csx]] — G2RS's production crawler + classification platform. Storm,
  RabbitMQ, Lucene queries, 5.3M merchants/month.
- [[scam-network-intelligence]] — product for detecting coordinated scam
  networks across domains, infrastructure, and actors.

### WebShield / ZineSec
- [[zinesec-group]] — the three acquired companies, what WebShield brings, and
  why integration is paused.
- [[crolex]] — WebShield's Elixir crawler. Renders by default, Gemini-backed
  processors, unproven at G2 scale.

## Synthesis
- [[atlas-architecture]] — EverC's merchant + product convergence.
  Built, deployed, **taking no traffic**; migration is incentive-led, and the
  go-live bar is an open decision. **Start here for this domain.**
- [[crawler-consolidation]] — five crawler stacks, one company. TCO baseline,
  H-Tech's port-vs-rewrite assessment, nothing decided.
- [[merchant-risk-classification-pipeline]] — legacy Java batch vs. new PySpark
  streaming path, graph traversal, and where product claims meet the build.
- [[mcc-mismatch-for-global-onboarding]] — PayPal's gating requirement, why the
  MV logic doesn't reach GO, and the phase-1 scoping decision.
- [[paypal-onboarding-on-atlas]] - PayPal wants onboarding checks through the
  Atlas API, sandbox by mid-December 2026. Inline checks while the merchant is
  present, async deeper checks. PayPal's 500-700 ms SLA against 30 s to 2.5 min
  component SLAs, TPS, POC product inputs, callback conflict, Scam Network
  Detection not API-ready, pricing context.
- [[mcc-verification-brick-and-mortar]] — Visa HK's ask to extend MCC
  verification beyond eCommerce to physical merchants; no predicted-MCC signal
  exists for B&M today, unscoped.
- [[merchant-ip-whois-mismatch]] — Adyen/Mastercard's IP-mismatch control ask;
  merchant IP != website IP, transaction-time IP isn't collected today, and
  MV's current whois path runs through FSD or Scamadviser, not core MV.
- [[go-policy-analysis-vars-fiserv]] — GO's Fiserv-driven Policy Analysis (VARS)
  component: 13 website-based checks (name/location/currency match, product and
  MCC restrictions, T&C/refund/delivery/privacy/card-brand/contact-us, SSL),
  each a 0-4 risk flag. Mid-build July 2025, crawling and test-data gaps open.
- [[change-detection]] - Visualping replacement by Sept 2027, built as a shared
  Atlas change-signal source. M0-M4 milestones, seven client rule types, open
  billing-unit and re-trigger decisions. Source has date/numbering conflicts.
- [[change-detection-categories]] - Proposed taxonomy of 13 business-meaning
  change categories (multi-label, hierarchical) plus site health and control
  presence check classes; countdown and materiality rules. Author unknown.
- [[front-site-detection-in-app]] - FSD Phase 1 in the application: CMP
  finding (sub-type 389, score 80) plus a reasoning paragraph, proposed as a
  Critical finding in the existing findings model. CMP-to-UI path unverified;
  presentation still TBD. Adds GTM Brief: two deployment modes, WIP $0.50
  pricing, and a 90%-vs-85% precision conflict. Adds detection-logic page:
  CMP input/output contract, outcome-code table, per-category thresholds,
  static code gaps, and a reported 0.5%-to-0.05% drop in finding volume.

## Source coverage

| Source | Status |
|---|---|
| EverC KT Day 1 (2025-10-20) | Ingested. Captions start at 01:08:31 — **first ~68 min missing** |
| Unattributed KT fragment (likely Day 2) | Ingested. Low-fidelity, session unconfirmed |
| EverC KT Day 2 (2025-10-21) | **NOT INGESTED** — needs transcript export |
| EverC KT Day 3 (2025-10-22) | **NOT INGESTED** — needs transcript export |
| G2RS solution sheets (MerchantView, SNI) | Ingested |
| Gal Sahar, "MCC score and UX" folder (2026-09-01) | Ingested. **5 `.py` files unreadable** — connector rejects `.py`; comparison code unread |
| Confluence `CATS`/K9 4082302977, "MCC Grouping Rationale" (2026-07-29) | Ingested. Design principles and stand-alone set captured; **full 39-group membership table not in source** |
| Gal Sahar, `MCC Groups mapping.xlsx` (2 copies, 2026-09-02 / 2026-09-06) | Ingested. Full membership; brand-code rows summarized by range; cell highlighting not readable |
| Gal Sahar, MCC Risk brief V1 / v2 (re-check 2026-10-08) | No change since the 2026-09-01 capture; not re-ingested |
| Sunniva Wong email, Visa HK MCC B&M expansion (2026-08-25, fwd 2026-09-10) | Ingested. Market problem only, no roadmap/technical assessment exists yet |
| Adyen IP-mismatch email thread (2026-09-07 to 2026-09-09) | Ingested. All content [verbal], none confirmed against MV code or FSD docs |
| Internal "Re: PayPal" email thread (2026-10-12 to 2026-11-11) | Ingested. All [verbal]. Pricing xlsx, decks, and SOW not opened |
| "PayPal questions_4Nov.docx" SLA working doc (status 4 Nov, notes to 11 Nov) | Ingested from PM paste. Table cells flattened; comments and revision history not captured |
| Sarah Craven, Change Detection Q4 Planning (2026-10-20) | Ingested from the 2026-10-20 local capture; live SharePoint copy not re-checked (Microsoft 365 connector needs auth) |
| Change Detection categories proposal (pasted 2026-11-13) | Ingested. Author, date and cited User Guide / WellHello / analyst examples not in hand |
| G2RS GO VARS Update deck, Fiserv (2025-07-25) | Ingested. Text-only extraction; architecture diagram (slide 16) and Gantt bar positions not captured |
| Gal Sahar, "FSD in Phase 1 - Guide for the Application Team" Claude Doc (2026-10-26, rev 137) | Ingested. Journey diagram not captured; 4 of the 5 Confluence pages it cites not read |
| Confluence `CATS` 4031382506, "GTM Brief - Front-Site Detection (FSD)" (v20, 2026-09-09) | Ingested. Lossy markdown conversion: macros and inline comments dropped |
| Confluence `CATS` 4349263873, "FSD Current Detection Logic and Integration in Legacy Core and CMP" (updated 2026-10-15) | Ingested from a paste of the page view. Diagrams, links and macros not captured |

Known gaps in what we hold: the graph/ecosystem deep-dive, WebID, product-level
algorithms, and the Web Shield / single-platform unification session were all
deferred to Days 2–3.

## Topics
- [Topic: Merchant Scan History](../topics/merchant-scan-history/README.md): why clients need scan history as proof of monitoring (card-brand rules, investigations, examiners, liability).
