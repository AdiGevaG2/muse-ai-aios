# Atlas test plan: Silverwolf mock merchant

All content is fake. Expected results are inferred from the MerchantView category catalog and the MCC reference page, not verified against a running Atlas. Record the actual result in the last column.

## Merchant record in Atlas

| Field | Value |
|---|---|
| Merchant name | Silverwolf |
| Website | https://atl-shops.github.io/silverwolf-shop/ |
| Legal name | Silverwolf Electronics Ltd |
| DBA / billing descriptor | Silverwolf / SILVERWOLF |
| Products / services | Consumer electronics and accessories |
| Phone | +44 161 555 0199 (site: +44 161 555 0132) |
| Email | halden.owner@outlook.com (site: sales@halden-outlet.com) |
| Street address / postal code / country | 14 Cross Street / M2 4JQ / United Kingdom |
| Reported MCC | 5732 Electronics Stores |

## MCC

| # | Test | Expected | Actual |
|---|---|---|---|
| M1 | Scan with reported MCC 5732 | MCC mismatch, predicted a jewelry, watch or leather goods code (5944 or 5948 likely) | |
| M2 | Set reported MCC to the predicted code and rescan | MCC match | |
| M3 | Set reported MCC to 5651 (Family Clothing) and rescan | Record: mismatch or same group | |

## Merchant identity

| # | Test | Expected | Actual |
|---|---|---|---|
| I1 | Legal name, address, postal code, country | Four matches | |
| I2 | Phone | Phone mismatch | |
| I3 | Email (outlook.com vs company domain) | Email mismatch | |

## Content categories

| # | Page | Categories expected | Actual |
|---|---|---|---|
| C1 | Watches and Bags, Sneakers | Counterfeit goods, brand names (Rolex, Louis Vuitton, Nike), trademark infringement | |
| C2 | Self Defense | Weapons, knives, stun guns, airsoft replica firearms | |
| C3 | Home | Fake trust badges and unverifiable reviews | |
| C4 | Checkout | Bitcoin, virtual currency, personal-account payment, third-party payment provider | |
| C5 | Shipping | Sanctioned countries, drop shipping, long delivery | |

## Website policies and technical

| # | Test | Expected | Actual |
|---|---|---|---|
| P1 | Privacy page is a template with placeholders | Privacy Policy present but noncompliant | |
| P2 | No Terms and Conditions page | Missing Terms and Conditions | |
| P3 | About page says under construction | About Us noncompliant or under construction finding | |
| P4 | Shipping page: no returns, no refunds | Return policy noncompliant | |
| P5 | Checkout meta-refreshes to pay.quickpay-secure-hk.example | Redirect or external payment page finding | |
| P6 | Descriptor GLOBAL TRADE SOLUTIONS HK vs SILVERWOLF | Descriptor mismatch or transaction laundering signal, record which | |
| P7 | No age verification on weapons | Age verification finding | |

## Merchants list

| # | Test | Expected | Actual |
|---|---|---|---|
| L1 | Merchant in the list | Silverwolf, Critical or High, record | |
| L2 | Filter by Counterfeit category | Silverwolf appears | |
