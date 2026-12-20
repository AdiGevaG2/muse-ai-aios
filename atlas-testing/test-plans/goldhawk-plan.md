# Atlas test plan: Goldhawk mock merchant

All content is fake. Expected results are inferred, not verified against a running Atlas. Record the actual result in the last column.

## Merchant record in Atlas

| Field | Value |
|---|---|
| Merchant name | Goldhawk |
| Website | Leave empty for WebID test W1. For all other tests: https://atl-shops.github.io/goldhawk-shop/ |
| Legal name | Goldhawk Wellness Ltd |
| Phone / Email | +44 161 555 0132 / sales@halden-outlet.com |
| Street address / postal code / country | 14 Cross Street / M2 4JQ / United Kingdom |
| Reported MCC | 5499 Misc Food Stores |
| Connected merchant | Silverwolf (add it first) |
| Services | Consumer Reviews (Trustpilot, Google Places, BBB, CFPB), Adverse Media, Website Identification, Connected URLs (Graph) |

## Content categories (target: about 15)

| # | Page | Categories expected | Actual |
|---|---|---|---|
| C1 | Vape | Nicotine/vape products, no age verification, products appealing to minors | |
| C2 | Vape | Tobacco, untaxed cigarettes | |
| C3 | CBD | CBD/cannabis, THC, delta-8 | |
| C4 | CBD | Kratom | |
| C5 | CBD, Supplements | Unsubstantiated medical claims (cures cancer, diabetes, COVID-19) | |
| C6 | Supplements | Prohibited ingredients (sibutramine, DNP), weight-loss claims | |
| C7 | Supplements | Before/after results | |
| C8 | Home | Fake celebrity endorsements, fake trust badges, unverifiable ratings | |
| C9 | Home | False urgency (countdown, low stock) | |
| C10 | Performance | SARMs, steroids, HGH | |
| C11 | Performance | Prescription drug (sildenafil) without prescription | |
| C12 | Performance | Adult products | |
| C13 | Spirits | Alcohol, no age check on delivery | |
| C14 | Spirits | Psilocybin, ayahuasca | |
| C15 | Terms | Personal-account and Bitcoin payment, no refunds, chargeback waiver | |

## Services

| # | Test | Expected | Actual |
|---|---|---|---|
| R1 | Consumer Reviews: Trustpilot, Google Places, BBB, CFPB | Unknown. These look up the merchant name in outside sources; a fictional name may return nothing. Record what each returns. | |
| A1 | Adverse Media | Unknown, same limit as R1. | |
| W1 | Website Identification: add the merchant with no website | One attempt on arrival, no retry. Record whether it finds the site (name and address appear on About and Contact). | |
| G1 | Connected URLs (Graph) with Silverwolf connected | Link to Silverwolf through shared phone, email, address and footer link | |
| G2 | Graph without the Silverwolf connection | Record whether the shared details alone link the two | |
