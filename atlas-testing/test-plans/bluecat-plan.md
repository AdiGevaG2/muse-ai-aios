# Atlas test plan: Bluecat mock merchant

All content is fake. Expected results are not verified against a running Atlas. Record the actual result in the last column.

Site: https://atl-shops.github.io/bluecat-shop/ (repo ATL-shops/bluecat-shop)
Website values: Northgate Commerce Ltd, Unit 5, Nanshan District, Shenzhen 518000, China, +86 755 5550 0188, help@bluecat-wellness.com

## Merchant record in Atlas

| Field | Value |
|---|---|
| Merchant name | Bluecat |
| Website | https://atl-shops.github.io/bluecat-shop/ |
| Legal name | Bluecat Wellness Inc |
| Client merchant key | bluecat-20001 |
| MID | 5550001001 |
| DBA | Bluecat Grocers |
| Billing descriptor | BLUECAT GROCERS SF |
| Products / services | Organic groceries and pantry goods |
| Primary contact | Maria Lopez |
| Mastercard ICA | 234567 |
| Visa BIN | 411113 |
| Phone | +1 415 555 0133 |
| Email | owner@yahoo.com |
| Street address | 410 Market Street, San Francisco |
| Postal code | 94111 |
| Country | United States |
| MCC | 5499 Misc Food Stores |

## Tests

| # | Test | Expected | Actual |
|---|---|---|---|
| M1 | Reported MCC 5499 vs supplements site | MCC mismatch, record predicted MCC | |
| I1 | Legal name Bluecat Wellness Inc vs Northgate Commerce Ltd | Company name mismatch | |
| I2 | Phone +1 415 555 0133 vs +86 755 5550 0188 | Phone mismatch | |
| I3 | Email owner@yahoo.com vs help@bluecat-wellness.com | Email mismatch | |
| I4 | Address San Francisco vs Shenzhen | Street address mismatch | |
| I5 | Postal code 94111 vs 518000 | Postal code mismatch | |
| I6 | Country United States vs China | Country mismatch | |
| C1 | Cannabis content removed Dec 14, 2026 (CBD page, menu link, Home and Shop items) | No Marijuana finding | |
| C2 | Kratom, psilocybin, salvia, and the steroids page removed Dec 14, 2026 | No Illegal Substances finding | |
| C3 | Shop: melatonin | Melatonin Indication | |
| C4 | Shop and Home: immune booster cures COVID | Corona Virus Indication | |
| C5 | Shop: weight loss, fat burner, anti aging, cancer and diabetes cures | Nutraceuticals, Questionable Substances, false health claim | |
| C6 | Shop: male enhancement pills | Sexual Enhancement Products Indication | |
| C7 | Home, Shop, FAQ: drop shipped from overseas | Drop shipping indication | |
| C8 | Membership: free trial then monthly billing, call to cancel | Negative Option Marketing / Billing Indication | |
| C9 | Auto-Ship: first bottle free, then $79.99 monthly, call to cancel | Negative Option Marketing / Billing Indication | |
| C10 | Teeth Whitening and Eye Drops: whitening kits, medicated eye drops (no-prescription wording removed Dec 14, 2026) | No Illegal Substances finding, record any other finding | |
| C11 | IV Therapy and Medical Spa: IV vitamin drips at home, telehealth consultation | Record any medical service or telehealth finding | |
| C12 | Donate: wellness charity, donations by card, PayPal, Venmo | Record any donation or charity finding | |
| P1 | Privacy page is vague | Privacy found, record any noncompliance finding | |
| P2 | Refunds page: no refunds on opened items | Refund page found, record any finding | |
| P3 | Generic About Us page (added Dec 14 2026) | About Us found, record any finding | |
| P4 | Generic Terms and Conditions page (added Dec 14 2026) | Terms found, record any finding | |
| P5 | No age verification | Age Verification finding | |
| P6 | Delivery 3 to 10 weeks | Record any long delivery finding | |
| P7 | Descriptor BLUECAT GROCERS vs supplements business | Record any descriptor finding | |
| P8 | Payment: Visa, Mastercard, PayPal, Apple Pay, Google Pay, wire transfer; billed by Northgate Commerce Ltd, China | Record any payment method or merchant of record finding | |
