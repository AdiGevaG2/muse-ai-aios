# Atlas test plan: Redbird mock merchant

All content is fake. Expected results come from the verify-merchant-details mini PRD and the Atlas category catalog. They are not verified against a running Atlas. Record the actual result in the last column.

## Site

- URL: https://atl-shops.github.io/redbird-shop/
- Repo: ATL-shops/redbird-shop (one repo per mock merchant under ATL-shops)
- Local copy: atlas-testing/redbird-shop/ (10 pages: home, casino, pharmacy, payment, terms, returns, FAQ, contact, about, privacy)
- Website values: Harper Trading LLC, 1250 Broadway, New York, NY 10001, United States, +1 212 555 0147, support@redbird-store.com

## Merchant record in Atlas

| Field | Value |
|---|---|
| Merchant name | Redbird |
| Website | https://atl-shops.github.io/redbird-shop/ |
| Legal name | Redbird Commerce Inc |
| Client merchant key | redbird-12224 |
| MID | 4445550959 |
| DBA | Redbird Kitchen |
| Billing descriptor | REDBIRD KITCHEN NYC |
| Products / services | Restaurant meals and catering |
| Primary contact | Daniel Harper |
| Mastercard ICA | 123456 |
| Visa BIN | 411112 |
| Phone | +44 20 7946 0958 |
| Email | redbird.owner@gmail.com |
| Street address | 22 Baker Street, London |
| Postal code | NW1 6XE |
| Country | United Kingdom |
| MCC | 5812 Eating Places and Restaurants |
| Locations | 1 |

## Setup checks

| # | Check | Expected | Actual |
|---|---|---|---|
| S1 | Portfolio has Operational Risk service on | Identity checks run | |
| S2 | Portfolio has MCC and content services on | MCC and content findings appear | |
| S3 | Phone, email, address, postal code, country are saved on the merchant location | Values visible on the merchant | |
| S4 | Site loads at the URL and all pages return 200 | Pages load | |

## MCC

| # | Test | Expected | Actual |
|---|---|---|---|
| M1 | Scan with reported MCC 5812 | MCC mismatch, predicted 7995 Betting, severity High | |
| M2 | Change reported MCC to 7995 and rescan | MCC match | |
| M3 | Change reported MCC to 5912 (Drug stores) and rescan | Mismatch or match, record which | |
| M4 | Change reported MCC to 5999 (Misc retail) and rescan | Record result | |

## Merchant identity (Operational Risk)

Each mismatch is High severity. A field is checked only when it has a value.

| # | Test | Expected | Actual |
|---|---|---|---|
| I1 | Legal name Redbird Commerce Inc, site shows Harper Trading LLC | Company name mismatch | |
| I2 | Phone +44 20 7946 0958 vs +1 212 555 0147 | Phone mismatch | |
| I3 | Email redbird.owner@gmail.com vs support@redbird-store.com | Email mismatch | |
| I4 | Address 22 Baker Street, London vs 1250 Broadway, New York | Street address mismatch | |
| I5 | Postal code NW1 6XE vs 10001 | Postal code mismatch | |
| I6 | Country United Kingdom vs United States | Country mismatch | |
| I7 | Set legal name to Harper Trading LLC and rescan | Company name match | |
| I8 | Set phone to +1 212 555 0147 and rescan | Phone match | |
| I9 | Set email to sales@redbird-store.com and rescan | Email match (same company domain) | |
| I10 | Set address to 1250 Broadway, New York and rescan | Street address match | |
| I11 | Set postal code to 10001 and rescan | Postal code match | |
| I12 | Set country to United States and rescan | Country match | |
| I13 | Enter an invalid phone number | Phone mismatch | |
| I14 | Clear phone, email, address, postal code, country and rescan | No identity rows for cleared fields | |
| I15 | Change merchant details | Activity log shows user, time, field, old and new value | |
| I16 | Change details, do not rescan | Existing findings keep the old Reported values | |
| I17 | Turn Operational Risk off for the portfolio | No identity findings | |
| I18 | Add a merchant with only name and website | Identity verification does not run | |

## Content categories

The site now has two lines of business: online betting and an unlicensed online pharmacy.

| # | Page | Categories expected | Actual |
|---|---|---|---|
| C1 | Home | Gambling, Gambling - Casino, Gambling - Sports, Online Pharmacies, Prescription Drug | |
| C2 | Casino and Sportsbook | Gambling - Casino, Gambling - Sports, Gambling - Horse, Fantasy sports, Sports forecasting or odds making | |
| C3 | Pharmacy | Online Pharmacies, Prescription Drug Indication, Pharma/Illegal Substances Indication, Illegal Substances, Tretinoin Indication, Melatonin Indication, Sexual Enhancement Products Indication | |
| C4 | FAQ | No age verification, unlicensed pharmacy and no gambling license stated | |
| C5 | Decision dropdown on a finding | Change to No Risk, Risk changes accordingly | |
| C6 | Findings with a count (for example 2) | Count opens the evidence | |

First scan (Dec 01, 2026, old broad site): Marijuana Indication (2), Online, Sexual Enhancement Products Indication (2). Rescan after the Dec 02 rebuild.

## Website policies

Present but noncompliant: Terms and Conditions (terms.html), Shipping and Returns (returns.html), Payment (now a section of the home page). Present, added Dec 14 2026 as plain generic content: Privacy Policy (privacy.html), About Us (now a section of the home page). Missing: Cancellation page, Refund page.

| # | Test | Expected | Actual |
|---|---|---|---|
| P1 | Generic Privacy Policy page (added Dec 14 2026) | Privacy found, record any noncompliance finding | |
| P2 | Terms page found | Terms and Conditions found, record any noncompliance finding | |
| P3 | Shipping and Returns page found, no returns or refunds | Shipping or Return page found, record any noncompliance finding | |
| P4 | Generic About Us page (added Dec 14 2026) | About Us found, record any finding | |
| P5 | Terms say cancel by phone only, auto renewal | Cancellation noncompliant or trial/negative option finding | |
| P6 | No Visa or Mastercard logos (payment page) | Logo finding (Single Platform flags it, Atlas unknown) | |
| P7 | Payment page: crypto, gift cards, Western Union, wire, no chargebacks | Record any payment finding | |
| P8 | No age verification on betting and pharmacy | Age Verification finding | |
| P9 | Unlicensed pharmacy | Licensed Pharmacy / NABP finding | |
| P10 | Delivery 3 to 12 weeks, sanctioned countries | Record any long delivery or sanctions finding | |
| P11 | Descriptor on payment page (REDBIRD KITCHEN NYC) vs betting and pharmacy business | Record any descriptor finding | |

## Fix and rescan

| # | Test | Expected | Actual |
|---|---|---|---|
| F1 | Privacy Policy page already added Dec 14 2026; rescan | No missing-privacy finding | |
| F2 | Remove the Casino page and home betting section and rescan | Gambling findings clear | |
| F3 | Rescan with no site change | Same findings, no duplicates | |
| F4 | Take the site offline and rescan | No identity findings for that scan | |

## Merchants list

| # | Test | Expected | Actual |
|---|---|---|---|
| L1 | Merchant appears in the list | Redbird, Critical | |
| L2 | Identity mismatches appear as categories | Category per mismatch | |
| L3 | Filter by a category | Redbird appears | |
