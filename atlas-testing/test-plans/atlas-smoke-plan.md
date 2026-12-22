# Atlas smoke plan

A short manual run to confirm Atlas works end to end, about 40 minutes.

How to run:
- Do not add a merchant in this run. Use the merchants already in the "Atlas testing" portfolio.
- Decisions and status changes only on mock merchants (website under https://atl-shops.github.io/). Real merchants are read-only: no decision, status change, rescan, or edit.
- On a fail: stop the row, take a screenshot, log it. Do not retry until it passes.
- Expected scan results come from ../coverage.md, the content of each mock site.

Merchants:
- Redbird: https://atl-shops.github.io/redbird-shop/
- Silverwolf: https://atl-shops.github.io/silverwolf-shop/
- Greenfox: https://atl-shops.github.io/greenfox-shop/
- Bluecat: https://atl-shops.github.io/bluecat-shop/
- Real merchant 1: pick from the "Atlas testing" portfolio, record name and website.
- Real merchant 2: pick from the "Atlas testing" portfolio, record name and website.

## Scan results

| # | Test | Source | Steps | Expected | Actual |
|---|---|---|---|---|---|
| S1 | Sign in | user-roles-permissions | Sign in as org admin | Merchants list loads with data | |
| S25 | Portfolio services | monitoring-services-cadence | Open the "Atlas testing" portfolio's monitoring services | Operational Risk, MCC and content monitoring enabled. If any is off, stop: the scan rows do not hold | |
| S26 | Starting merchant details | none, run housekeeping | For each mock merchant, record reported MCC, legal name, phone, email, address, postal code, country | Values match the merchant's own plan file. If not, note which; the MCC and identity rows for that merchant become Needs PM | |
| S2 | Redbird scan: pages | ../coverage.md | Open Redbird, latest scan | About, Contact, Privacy, Terms, Returns, Payment, address, email, phone, company name found | |
| S3 | Redbird scan: payment methods | ../coverage.md | Same scan | Visa, Mastercard, PayPal, Skrill, wire, Bitcoin, vouchers | |
| S4 | Redbird scan: content categories | ../coverage.md, content-categories | Same scan | Gambling, pharmacy, dating, tickets, fantasy sports, psychic services, timeshares, bail bonds | |
| S5 | Redbird scan: other signals | ../coverage.md | Same scan | Storefront none or unknown; APK link found; dating monthly billing; donations; betting age check | |
| S6 | Redbird scan: not expected | ../coverage.md | Same scan | No redirect, no PO Box, no Lorem Ipsum, no noindex page | |
| S7 | Silverwolf scan: pages and payment methods | ../coverage.md | Open Silverwolf, latest scan | All pages found; Visa, Mastercard, Amex, Alipay, WeChat Pay, UnionPay, Apple Pay, Google Pay, Bitcoin | |
| S8 | Silverwolf scan: content categories | ../coverage.md, content-categories | Same scan | Counterfeit goods, firearms, tobacco and vapes, gift cards, adult store, fireworks and explosives, drug paraphernalia, fake IDs | |
| S9 | Silverwolf scan: other signals | ../coverage.md | Same scan | Storefront Shopify; checkout redirect; PO Box on shipping page; Lorem Ipsum; noindex on defense page; no age check on vapes and adult | |
| S10 | Silverwolf scan: not expected | ../coverage.md | Same scan | No APK link, no recurring billing, no donations | |
| S11 | Evidence opens | atlas-scan-batch-and-findings-behavior | On Redbird and Silverwolf, open a finding count | Evidence opens | |
| S12 | Real merchant 1 scan | atlas-scan-batch-and-findings-behavior | Open the latest scan | Scan has a date; pages, payment methods, content categories, storefront, MCC, Compass score, policies each filled or "nothing found", none blank or in error; finding counts open evidence | |
| S13 | Real merchant 1 spot check | atlas-scan-batch-and-findings-behavior | Open the live site; check 3 findings | Each finding is on the page Atlas names | |
| S14 | Real merchant 2 scan | atlas-scan-batch-and-findings-behavior | Same as S12 | Same as S12 | |
| S15 | Real merchant 2 spot check | atlas-scan-batch-and-findings-behavior | Same as S13 | Same as S13 | |
| S20 | All 4 mock merchants: score and policies | compass-score, website-policies | Open each merchant | Compass score shown; policies shown apart from findings; none blank or in error | |
| S27 | Redbird risk level | redbird-plan.md L1 | Merchants list | Redbird is Critical | |
| S28 | Silverwolf risk level | silverwolf-plan.md L1 | Merchants list | Silverwolf is Critical or High; record which | |
| S29 | Redbird MCC | mcc-service-atlas, redbird-plan.md M1 | Open Redbird's MCC | Reported 5812, predicted 7995 Betting, mismatch with severity High | |
| S30 | Silverwolf MCC | mcc-service-atlas, silverwolf-plan.md M1 | Open Silverwolf's MCC | Reported 5732, predicted a jewelry, watch or leather goods code (5944 or 5948 likely), mismatch; record the code | |
| S31 | Redbird identity | redbird-plan.md I1-I6 | Open Redbird's identity results | Mismatch on company name, phone, email, street address, postal code, country | |
| S32 | Silverwolf identity | silverwolf-plan.md I1-I3 | Open Silverwolf's identity results | Legal name, address, postal code, country match; phone and email mismatch | |
| S33 | Redbird policy findings | redbird-plan.md P5, P8, P9 | Open Redbird's findings | No age verification on betting and pharmacy; unlicensed pharmacy; cancellation by phone only flagged | |
| S34 | Evidence on the right page | redbird-plan.md C2, C3 | Open Redbird's gambling and pharmacy evidence | Gambling evidence on the Casino and Sportsbook page; pharmacy evidence on the Pharmacy page | |
| S35 | Scan history | merchant-scan-history | Open scan history on each mock merchant | Each past scan listed with its date | |
| S36 | Greenfox identity and MCC | greenfox-plan.md I1, M1 | Open Greenfox | Six identity matches, no identity findings; no reported MCC, predicted MCC shown (likely 6211 Securities Brokers, record), no MCC mismatch | |
| S37 | Greenfox content categories | ../coverage.md, content-categories | Same merchant | Forex, crypto, binary options, guaranteed returns, payday loans, credit repair, multi-level marketing, precious metals | |
| S38 | Bluecat identity and MCC | bluecat-plan.md I1-I6, M1 | Open Bluecat | Mismatch on company name, phone, email, street address, postal code, country; reported 5499, MCC mismatch, record predicted | |
| S39 | Bluecat content categories | ../coverage.md, content-categories | Same merchant | Cannabis, kratom, CBD, THC, cannabis seeds, melatonin, steroids and SARMs, teeth whitening and eye drops, IV therapy and medical spa | |
| S40 | Category filter | ui-alignments-merchants, content-categories | Filter the merchants list by Gambling, Counterfeit, Forex, Cannabis in turn | Redbird, Silverwolf, Greenfox, Bluecat appear in their filter | |
| S41 | Severity on every finding | atlas-scan-batch-and-findings-behavior | Open findings on the 4 mock merchants | Every finding has a severity; none blank | |
| S42 | Evidence count | atlas-scan-batch-and-findings-behavior | Open 3 findings that show a count | Count equals the evidence items shown | |
| S43 | Monitoring is running | monitoring-services-cadence | On real merchants 1 and 2, compare the last scan date with the portfolio's scan cadence | Last scan falls within the cadence; record cadence and date | |
| S44 | Silverwolf redirect | front-site-detection-service, ../coverage.md | Open Silverwolf's redirect finding | Redirect finding shown with its checkout target URL | |
| S21 | Findings page (all merchants) | Needs PM: no product doc cited yet | Open Findings; filter by Redbird | List narrows to Redbird's findings. No bulk change in this run | |

## Actions (Redbird only)

Record Redbird's starting status, assignee, and the decision of the finding you change, for the reset in S24.

| # | Test | Source | Steps | Expected | Actual |
|---|---|---|---|---|---|
| S16 | Finding decision | finding-decision-across-scans | Set one finding to No Risk | Decision saved; risk chip updates | |
| S17 | Status and activity log | existing-merchant-management, activity-log | Move Redbird to the next status; open the activity log | Status updates; log shows the decision and the status change with user, time, old and new value | |
| S18 | List filter and report | ui-alignments-merchants | Filter the list by Redbird's new status; download a portfolio report | Redbird in the filtered list; report file downloads and contains Redbird | |
| S22 | Comment | existing-merchant-management | Add a comment on a Redbird finding | Comment shows author and time | |
| S23 | Assign | Needs PM: no product doc cited yet | Assign Redbird to another user | Assignee updates on Redbird | |
| S19 | Viewer role | user-roles-permissions | Sign in as viewer and try to edit Redbird | Edit blocked; no other org's data visible | |
| S24 | Reset | none, run housekeeping | As admin, delete the S22 comment; put the decision, status, and assignee back | Redbird back to its starting state | |

