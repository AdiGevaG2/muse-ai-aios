# Payoneer pain points (2024-2026)

Payoneer's instance has had repeated outages and scan delays, Checkout has data-quality bugs, and CS doubts the client is sold on the add-ons. Back to [[payoneer-account-overview]].

## Incidents on the dedicated instance
- Database (Aurora) read-only failovers, Oct 2025 and Jul 2026. [verbal] IR refs 2, 14
- SLA breaches and stuck Quick Insights scans, Oct 2025. [verbal] IR refs 8, 14
- Why it matters: the tenant is dedicated ([[payoneer-setup-and-portfolios]]), so every failover is visible only to Payoneer. [hunch]

## Checkout data-quality bugs
| Issue | Ticket | Tag and source |
|---|---|---|
| Phone/email mismatch findings with unexplained data, possible leakage | MERV-44980 | [verbal] IR ref 15 |
| Evidence screenshot taken from the wrong website | RT-1407 | [documented] IR ref 16 |
| Shopify back-end/front-end URL pairs cause false-positive redirect hits | none cited | [verbal] IR ref 17 |

## Findings volume
After the Jan 2024 Ecosystem growth (200K to 800K URLs), Payoneer complained about the growth in critical and high unreported findings. [verbal] IR ref 9

## Core classification problems (Slack notes, Dec 2026)
- Payoneer's side: social profiles submitted as URLs; API client that does not see evidence and dislikes false positives; illegal activity through unreported sites goes uncaught. [verbal] SN
- EverC's side: Payoneer sends up to about 15% of signups and asks for sub-second response before EverC joins onboarding; nobody at Payoneer owns the classification. [verbal] SN
- Tension with the 2024 complaint above (too many unreported findings vs missed unreported sites): conflict 16 in [[payoneer-open-gaps-and-conflicts]].
- Detail: [[payoneer-core-business-and-classification]]

## Upsell gap
CS was unsure Payoneer was convinced by the MV add-ons: Ecosystem, WebID, MCC, Instant Onboarding, Front Site Detection. [verbal] IR ref 18. These echo the 2018 asks in [[payoneer-services-in-use]] (MCC mismatch, reverse WebID). [hunch] Dec 2026: a colleague is not sure Payoneer uses WebID or FSD, and thinks Payoneer may misread Graph outcomes. [verbal] SN ([[payoneer-core-business-and-classification]])

## By account
Ecosystem-driven findings volume is a core issue; Shopify redirect and MCC false positives are Checkout issues. [verbal] VC refs 13, 14, 15. The MCC false-positive example is a Precious Metals category case (Feb 2026). [verbal] VC ref 15. The Oct 2025 QI SLA breach likely belongs to Checkout; see [[payoneer-open-gaps-and-conflicts]] item 6. See [[payoneer-core-vs-checkout]].

SLA reference: Quick Insights targets 60 minutes, about 90% under 10 minutes. [documented] GE ref 1 ([[payoneer-g2-vs-everc-capabilities]])

Status of each ticket: Unknown.
