# Payoneer QBR meeting, 2 December 2026

The client QBR took place on 2 December 2026 and became an Atlas demo plus a client priorities round; the compliance and scheme update was moved to a separate session. Back to [[payoneer-account-overview]]; plan it followed: [[payoneer-at-risk-and-qbr-plan]].

Source: `QT` = [2026-12-02-payoneer-qbr-meeting-transcript](../source/2026-12-02-payoneer-qbr-meeting-transcript.txt), auto-generated Teams transcript, speaker names as transcribed. [verbal] QT throughout (what people said on the call); the transcript has recognition errors, so quotes of numbers and names need a check against the recording.

## Who attended
- Payoneer: Carl Degroote (heads risk and compliance for Checkout, with Richard, who did not join), Tal Koren (portfolio risk management for the compliance organisation, core platform and B2B invoicing), Helen Rapaport (Checkout line-of-business expert), Sven Siorpaes (Checkout product, onboarding and merchant risk), Khairul Harun. Sven left early; Carl left at 1:28.
- G2RS and EverC: Juan Jose Jovel Ramos (senior customer success), Shirly Lustik, Jack Voice (enterprise account executive), Alla Avgustinov and Adi Geva (Atlas product), Sasha (risk operations analyst on manual checkout reviews; side not stated).
- Changed agenda: the compliance and scheme update (Franz) was dropped and will be a separate session.

## What Payoneer said about 2027 priorities
Checkout (Carl):
- Moved its whole portfolio to Stripe; processing volume grows about 25% a year and should end 2026 near $1.2B. Stripe's risk appetite and the appetite of alternative payment providers are still being learned.
- Core merchants: cross-border tangible goods, SMBs at about $100K a month, in Hong Kong, Singapore, US, UK; Europe next. New lines of business: gaming, streaming and other digital.
- Priority 1: faster assessment of restricted lines of business (about 30), by an in-house or vendor agent that checks Payoneer's own supportability criteria and external sources, then recommends to Helen to sign off.
- Priority 2: more automated onboarding decisions; a reliable merchant trust score (not a credit score), built in-house, but a provider that keeps a model updated with Payoneer data would be preferred.
- Priority 3: financial information for larger merchants (example: Vietnam furniture, pre-orders, exposure up to $0.5M-1M).
- Lifecycle today: Payoneer central does KYC; Checkout scans the website with a provider (monthly website monitoring is already done with EverC), then asks every merchant for processing history (high friction, to be replaced by collateral packages by merchant model), then monitors chargebacks and ticket size in-house with BI tools. Consumer fraud uses Stripe Radar and is not up for vendor change. Monitoring vendors are being looked at.

Core platform and B2B invoicing (Tal):
- New customer lifecycle onboarding system is live after a two-year rollout. The rules-and-models platform slipped from 2026 to 2027; 700 rules from a 15-year-old in-house engine are being migrated; models are built in-house and the vendor supplies the rules engine.
- Q1 and Q2 2027 focus: rolling out that system, data enrichment vendors, retiring legacy rules.
- EverC use today: onboarding and line-of-business URL monitoring for the B2B invoicing platform, which she identifies as MerchantView, plus the human analyst service. Customers get this product after opening a Payoneer account, so it can start at any point of the account life cycle.
- 2026 card scheme violations: about 90-95% were illegal pharma sellers posing as freelancers or B2B sellers on the invoicing platform. Pharma and tobacco are prohibited, so there is no policy to check; the problem is identification. Signals are too few at registration.
- Go-to-market is moving upmarket (managed customers, Chinese sellers, travel). AI is a priority but behind; an in-house case management system with agents is in rollout.

## What G2RS presented (Adi, Alla)
- Feature map: Payoneer uses 13 features today; Atlas has 19, with 13 more by end of 2026 and 8 more by end of February 2027. Of the features Payoneer uses, only merchant history is "planned next"; the rest exist in Atlas. Day-one parity on migration, so the client sees no gain from this slide alone (see reactions).
- Live in Atlas now: finding handling, investigation, merchant status, snooze (almost never used by Payoneer), comments, disputes, risk appetite, G2RS review, monitoring controls, URL-level report (the report Payoneer uses most), portfolio hierarchy, user management, Graph.
- End 2026: add-merchant wizard, bulk upload, API, existing merchant management (approve, reject), analyst assignment, graph evidence screenshots, client migration.
- End February 2027: report center, finding summary report, agentic underwriting, web traffic, watch lists and adverse media. Alla later said watch lists and sanction lists may land in early 2027.
- Front-site detection: live in Atlas this quarter (by year end). Explains why a site looks like a front, shows evidence screenshots, applies the portfolio's risk level, available by API GET. Works on templated and non-checkout sites. [verbal]
- Web traffic is a separate feature that appears in the same findings. Transaction laundering monitoring and change detection (before and after of policy or payment pages, 2027) are in development.
- WebID: finds a URL from legal name, address, phone, email; only suggests sites above a confidence threshold. Graph: links sites by email, address and other identifiers. MCC prediction, with a mismatch finding when the reported MCC differs.
- Customer reviews and adverse media: Trustpilot, Google reviews, BBB and CFPB for North America, monitored over time; adverse media and legal listings screened on an ongoing or ad hoc basis.
- Agentic underwriting: automated card-brand checks for high-risk categories (adult, tobacco, gambling, pharma, crypto), evidence handed to a human for the verdict.
- Short demo: merchant list sorted by review status then risk level; settings with portfolios, service cadence, content and MCC category overrides, combined rules; finding evidence, disputes, MCC predicted vs reported, graph.

## Answers and commitments
- MerchantView stays supported; no sunset planned; migration to Atlas is optional. The MerchantView API integration is offered for Atlas too; Juan will share API specs so Payoneer can scope migration "2027 or beyond". Tal had planned no integration work and was relieved.
- Contract: new Atlas services are added to the existing contract, no renegotiation; they carry a price (Juan, Jack). Carl: wants it if priced right.
- Proof of concept: Carl and Tal each have lists of known front sites and good and bad websites. Test is onboarding signal only (URL and basic account data, no transactions). Juan and Jack coordinate; Payoneer to send lists. Adi invited Carl to be a design partner for front-site detection.
- Follow-up session offered for a full UI demo; compliance session to be scheduled.

## Client reactions
- Carl did not see the value of the feature-parity slide ("I was expecting more innovation, more intelligence"); he assumed Atlas would at minimum do what Payoneer does today. [verbal] Adi and Juan explained the slide maps current use only. This matches the At Risk concern about value ([[payoneer-at-risk-and-qbr-plan]]).
- Front-site detection and web traffic: strong interest from both Carl and Tal. Carl: "this feature is something everybody wants if it's good".
- Agentic underwriting: Carl said Checkout has no gambling or adult merchants, so not relevant now; the ideal for restricted lines of business is to upload Payoneer's own onboarding framework (about 30 lines of business) so the provider checks every URL against it. Alla said policy enrichment is where the product is heading. Tal saw it as a Checkout product.
- Web traffic uses at Payoneer: confirm real business, flag sanctioned-country traffic (a Cuba case found only by traffic analysis).

## Ideas Carl gave
- Compare the onboarded URL with the callback URL after a test payment; G2RS said it already runs a transaction laundering test service.
- Compare price points on the site with price points seen in transactions; front sites have odd or wide price ranges. Possible transaction data upload or API.
- Offer an optional test transaction on high-risk sites.

## Links
- Needs: restricted-line-of-business agent, trust score, front sites and pharma abuse extend [[payoneer-client-needs-and-asks]]. The AI agents and orchestration asks from the Nov call were not discussed again.
- Pharma abuse on the invoicing platform and "unreported sites" [[payoneer-core-business-and-classification]]: Tal's account confirms the misuse by sellers posing as freelancers; consistent with SN. [verbal]
- RFI and renewal: [[payoneer-checkout-rfi-and-renewal]]. Carl: "if we decide to switch in January next year", which ties to the 1 Jan 2027 core MerchantView expiry ([[payoneer-contracts-and-arr]]). [verbal, inference]
- Monitoring vendors being evaluated by Checkout: [[payoneer-g2-vs-everc-capabilities]].
- WebID doubt and front-site detection answer the unreported-sites problem in [[payoneer-pain-points]]. [hunch]
