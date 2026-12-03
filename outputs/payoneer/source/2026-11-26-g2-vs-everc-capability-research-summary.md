---
captured: 2026-11-26
origin: Claude research summary over internal Confluence and Slack, pasted by the PM. States itself that the monitoring part is inferred.
status: raw, do not edit. Secondhand summary; cited pages not re-read.
---

Neither platform covers everything Payoneer needs. The G2 side brings **historical merchant intelligence** (Merchant Map / transaction-laundering history) and approve/decline decisioning. The EverC side brings **live website and ecosystem analysis, identity matching, evidence workflows and human analysts (RIS)**. Both overlap on the basics: content-risk findings, payment-page checks, MCC verification, onboarding plus monitoring, and UI/API access. I found an internal capability comparison for onboarding (GO vs MerchantView Quick Insights), but **not one for monitoring (PMM vs MV)**. I also don't know which optional flags Payoneer has enabled, so treat the monitoring parts as inferred.

**Onboarding: Global Onboarding (G2) vs MerchantView Quick Insights (EverC)** [1]

| Capability | G2 - Global Onboarding | EverC - MerchantView QI |
|---|---|---|
| Content risk findings | Yes, Content Compliance | Yes, Content Risk Classification |
| Payment page check | Yes (Operational Risk Policy Analysis) | Yes |
| MCC | Yes, MCC verification | Yes, MCC detection and verification vs. reported (flag) |
| UI + API | Yes | Yes |
| Speed (SLA) | <10 min automated; 24h analyst | 60 min, ~90% under 10 min |
| Merchant Risk History (20+ yrs of TL and content-compliance history, SSL cert, MCC history, count of acquirers used) | Yes, G2 only | No |
| Approve / Pending decisioning | Yes | Decline only, plus Allow/Dispute/Reject on findings |
| Risk score on findings | Yes | - |
| Entity extraction and matching (phone, address, email vs. reported) | No | Yes, EverC only |
| Availability / redirect detection | No | Yes |
| Front-Site Detection (FSD) | No (FSD reasoning listed as evidence only) | Yes (flag) |
| ScamAdviser + Tranco signals | No | Yes (flag) |
| WebID (find a merchant's sites from its details) | - | Yes, included |
| Ecosystem (connected high/critical entities) | No | Yes |
| Evidence workflow (snooze, dispute, notes) | Notes only | Yes |
| Auto-send to monitoring, bulk upload (2K) | - | Yes |

**Monitoring and services (inferred, not from a comparison doc)**
- **Both:** ongoing website content monitoring. PMM on G2 and MV monitoring scans on EverC both cover Mastercard's MMSP monitoring service. The MMP reporting PRD treats "G2 Single Platform (PMM/GO)" and MerchantView as separate legacy pipelines feeding the same Mastercard report [2].
- **G2 only:** Merchant Map / known-launderer history applied to Payoneer's merchants.
- **EverC only:**
  - Ecosystem graph. Payoneer's grew to about 800K URLs [3].
  - Callback API that sends results only when they change [4].
  - **Human analyst services:** HUMINT/Proactive for Payoneer and RIS for Checkout [5][6]. There's no G2-side equivalent in the diagram, unless Payoneer uses GO Analyst mode.

**Overlap to watch**
Payoneer core appears on both platforms, so its merchants may be onboarded and monitored twice. That's two sets of findings for the same merchants, and two MMP reporting pipelines. Payoneer Checkout is on EverC only, so it gets none of the G2 history signals.

**What would close the gaps**
- Confirm which Payoneer entity and merchant population goes to PMM/GO versus MV (the CSM, or the slide owner).
- Confirm which MV flags Payoneer has on (MCC, FSD, ScamAdviser).
- I can also look for the Legacy MV / Atlas migration plan for Payoneer, which would show how the two are meant to converge [7].

*References*
[1] Confluence PROD - Onboarding: Quick Insights & Global Onboarding, Jun 2026 (https://g2rs.atlassian.net/wiki/spaces/PROD/pages/4031909814)
[2] Confluence UP - MMP Reporting PRD, Jul 2026 (https://g2rs.atlassian.net/wiki/spaces/UP/pages/4032594041)
[3] #team-cs - Payoneer ecosystem growth, Feb 5, 2024 (https://g2risk.enterprise.slack.com/archives/C01UA5TPYSG/p1707141662404449)
[4] Confluence PROD - Payoneer integration notes, 2017-2018 (https://g2rs.atlassian.net/wiki/spaces/PROD/pages/4031906702)
[5] Confluence RISKB - All Proactive Service Violation Coverage (https://g2rs.atlassian.net/wiki/spaces/RISKB/pages/4029908137)
[6] Confluence CATS - Payoneer checkout workflow automation, Feb 2026 (https://g2rs.atlassian.net/wiki/spaces/CATS/pages/4031382568)
[7] Confluence Rocket - Legacy MV Migration Runbook (https://g2rs.atlassian.net/wiki/spaces/Rocket/pages/4262494214)
