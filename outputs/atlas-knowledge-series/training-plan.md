# Atlas Training Plan for Customer Success and Sales

Owner: Adi Geva, Senior PM, Atlas
Status: Draft, 2026-11-17

## Goal

Customer Success Managers and Sales can explain Atlas, its roadmap, and the move from the legacy products to clients, without product team support on the call.

- **Why we need it:** Atlas replaces MerchantView, WebShield, and Single Platform, and every client moves to it. Customer Success and Sales lead those client conversations.
- **Value for the client:** clients get one consistent answer on what Atlas does, what is coming, and what changes for them.
- **Why now:** the quarter runs November 2026 to February 2027, and NAB is due at full parity in production on December 31, 2026. Client conversations about the move start before that date.

## Audience

- Customer Success Managers
- Sales

Customer Success and Sales attend all five sessions together and follow the same plan.

## Agenda

Five live sessions, 1 hour each. Sessions 1 to 4 follow one merchant through the Atlas user journey: set up the account, add the merchant, onboard and approve it, monitor it, then act on its findings and report. Each of these sessions presents its features in journey order and ends with a live demo in the Atlas prototype that continues from the previous session's demo. Session 5 covers the roadmap, the move to Atlas, and what to tell clients.

The training covers features delivered in Q3 2026, features committed for Q4 2026, and the Atlas capabilities. Features planned after Q4 2026 are not part of the training.

Content comes from the Atlas Internal Training deck, which is internal only. Each feature list shows the feature's status, so presenters know which features clients can use today and which are coming this quarter.

| Session | Journey step | Features |
|---|---|---|
| 1 | Why Atlas and the core configurations | 3 |
| 2 | Add, onboard, and approve a merchant | 14 |
| 3 | Monitor a merchant and review its findings | 11 |
| 4 | Act on findings and report | 11 |
| 5 | Roadmap, the move to Atlas, and talking to clients | 2 |

### Session 1: Why Atlas and the core configurations

Goal: attendees can explain why Atlas replaces the three products and can set up the core configurations that the rest of the series builds on: portfolios, risk, monitoring schedule, and user roles.

Format: presentation and a short demo.

1. The three products and their clients
2. Client usage today
3. Client pain points and MerchantView feedback
4. What Atlas keeps and adds, the user journey, and how Atlas answers client feedback
5. How Atlas is structured, and what it gives the client:
   - A merchant is added to the organization once and sits in one or more portfolios. Each portfolio checks it its own way, with its own onboarding and monitoring services, cadence, rules, and risk appetite, set through the categories matrix and the rule matrix. The merchant keeps one record and one history across portfolios. Every merchant has a status: To Review, Under Review, Approved, Rejected, or Terminated.
   - Users belong to the organization. An organization-level user has access to every portfolio. A portfolio-level user has access only to the portfolios they are given, with a role in each.
6. Features:

**Set up the core configurations**

| Feature | Status |
|---|---|
| Portfolio hierarchy | Live |
| Monitoring cadence | Live |
| User management | Live |

7. Short demo: set up the portfolio hierarchy, set a portfolio's risk appetite in the categories matrix and the rule matrix, set the monitoring schedule for each service, add a user, and give the user a role.

### Session 2: Add, onboard, and approve a merchant

Goal: attendees can add merchants, show every onboarding check on one merchant, and show the approval decision. The question for this step: should the client do business with this merchant?

1. Features:

**Add merchants**

| Feature | Status |
|---|---|
| Add Merchant wizard | This quarter |
| Existing merchant management | This quarter |
| Atlas API | In development |

**Check who the merchant is**

| Feature | Status |
|---|---|
| Identity check | Starting development |
| MCC service | In development |
| WebID | In development |
| Watchlists, Sanctions, and Legal | This quarter |

**Check the business behind the website**

| Feature | Status |
|---|---|
| Front site detection | This quarter |
| Web traffic | This quarter |
| Scams detection | This quarter |
| Agentic underwriting | Starting development |

**See the merchant's connections**

| Feature | Status |
|---|---|
| Connected sites | This quarter |
| Graph and Merchant Map® | Starting development |

**Decide**

| Feature | Status |
|---|---|
| Merchant status | Live |

2. Live demo: in the account set up in session 1, add a merchant with the wizard, add merchants in bulk, and update an existing merchant. Then open the new merchant, see every onboarding check on one screen, open the connected sites and the graph, and approve the merchant.

### Session 3: Monitor a merchant and review its findings

Goal: attendees can show how an approved merchant is monitored and how a finding reaches the client. The question for this step: is this live merchant still compliant?

1. Features:

**Set up monitoring**

| Feature | Status |
|---|---|
| Monitoring controls | Live |

**What Atlas checks**

| Feature | Status |
|---|---|
| Content Compliance | Live |
| Content categories | In development |
| Create your own categories | This quarter |
| Website policies | This quarter |
| Website compliance checks | Starting development |
| Change detection | This quarter |

**How a finding reaches the client**

| Feature | Status |
|---|---|
| G2 review | Live |
| Batch release | Live |
| System notifications | This quarter |

**Investigate a finding**

| Feature | Status |
|---|---|
| Finding investigation | Live |

2. Live demo: the merchant approved in session 2 moves into monitoring on the schedule set in session 1. Pause and resume monitoring, receive a notification of a released batch, then open a finding, its evidence, and what changed on the page.

### Session 4: Act on findings and report

Goal: attendees can show how an analyst acts on a finding and reports on the portfolio.

1. Features:

**Act on a finding**

| Feature | Status |
|---|---|
| Interface improvements | In development |
| Analyst assignment | This quarter |
| Finding comments | Live |
| Snooze and reactivate | Live |
| Finding disputes | Live |

**Track what happened**

| Feature | Status |
|---|---|
| Activity log | This quarter |

**Report**

| Feature | Status |
|---|---|
| Report Center | This quarter |
| Merchant summary report | Live |
| Finding summary report | This quarter |
| URL-level report | Live |
| MMP report | Live |

2. Live demo: open the finding from session 3, assign it to an analyst, comment on it, snooze it, dispute it, check the activity log, then generate reports from the Report Center.

### Session 5: Roadmap, the move to Atlas, and talking to clients

Goal: attendees can present the roadmap, guide a client through the move to Atlas, and answer client questions within What to Tell Clients.

1. Roadmap: what Atlas delivered in Q3 2026 and what it delivers in Q4 2026
2. Migration plan, NAB first, and open risks
3. Features:

| Feature | Status |
|---|---|
| Client data migration | Starting development |
| Help Center | This quarter |

4. What to Tell Clients, and answers to common objections
5. Role play: a MerchantView client asks what they gain by moving to Atlas, what changes for them, and when a feature arrives
6. Knowledge check

## What to Tell Clients

- Present roadmap themes without dates.
- Do not present features planned after Q4 2026. If a client asks, say they are direction, not committed.
- MerchantView, WebShield, and Single Platform keep running for each client until that client moves to Atlas.
- Do not share a date for retiring the legacy products. No date is committed.
- Never show the Atlas Internal Training deck to a client. It holds client names, usage numbers, and pain points.
- For clients, use the Atlas Overview deck without its internal-only migration slides, slides 14 to 16 of that deck.
- External use of the Atlas Overview deck needs Marketing approval.

## How We Know It Worked

Each attendee passes the knowledge check at the end of session 5.

## Logistics

- Presenter: Adi Geva presents all five sessions.
- Length: 1 hour per session.
- Recording: each session is recorded and shared with attendees and new hires.

## Open Questions

1. What are the session dates, and do all sessions happen before December 31, 2026?
2. What is the passing score for the knowledge check, and who writes the questions?
3. Which objections do Sales and Customer Success hear about Atlas? Sales leadership supplies the list before session 5 is built.

## Sources

- Atlas Internal Training deck: https://claude.ai/artifact/TwthVVb2AtJMr86eXCJmgW. Source files are in `outputs/atlas-knowledge-series/deck/`. The user journey comes from the deck's journey slide. Feature status comes from the label on each feature slide, read on 2026-11-17. Q3 and Q4 scope comes from the deck's roadmap slides and its Atlas capabilities slide. MerchantView usage comes from Looker and Mixpanel, pulled November 17, 2026.
- Atlas Overview deck: https://claude.ai/artifact/3dH16ncVcV8tmxSGDMTBi7. Source files are in `outputs/atlas-decks/atlas-overview/`, slides 14 to 16 for the roadmap and migration.
- System structure: Confluence "Draft: Account Hierarchy: Unified Platform" (PROD space, page 4031909778), read 2026-11-18. Merchant status names confirmed by the PM on 2026-11-16.
- Confluence search on 2026-11-16 found no existing Atlas training or enablement plan.
