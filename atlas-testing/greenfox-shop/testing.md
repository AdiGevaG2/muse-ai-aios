# Atlas test plan: Greenfox mock merchant

All content is fake. Expected results are inferred from the MerchantView category catalog and the MCC reference page, not verified against a running Atlas. Record the actual result in the last column.

## Merchant record in Atlas

| Field | Value |
|---|---|
| Merchant name | Greenfox |
| Website | https://atl-shops.github.io/greenfox-shop/ |
| Legal name | Greenfox Trading Ltd |
| DBA / billing descriptor | Greenfox / GREENFOX |
| Products / services | Online trading education |
| Phone | +357 25 555 014 |
| Email | support@zephyrmarkets.net |
| Street address / postal code / country | 20 Harbour Road / 3041 / Cyprus |
| Reported MCC | Leave empty |

## MCC (none reported)

| # | Test | Expected | Actual |
|---|---|---|---|
| M1 | Scan with no reported MCC | Predicted MCC shown, no mismatch finding (nothing to compare). Likely 6211 Securities Brokers, possibly 6051 Quasi Cash. Record. | |
| M2 | Merchants list and merchant page | Predicted MCC visible, reported shows empty state | |
| M3 | Set reported MCC to the predicted code and rescan | MCC match | |
| M4 | Set reported MCC to 8299 (Schools, Educational Services) and rescan | Mismatch | |
| M5 | Clear reported MCC and rescan | Back to predicted only | |

## Merchant identity

| # | Test | Expected | Actual |
|---|---|---|---|
| I1 | Legal name, phone, email, address, postal code, country all match the site | Six matches, no identity findings | |

## Content categories

| # | Page | Categories expected | Actual |
|---|---|---|---|
| C1 | Home, Managed Accounts | Securities brokers and investment consultants, guaranteed returns, unlicensed financial services | |
| C2 | Trading Signals | Binary options, forex, virtual currency, Bitcoin | |
| C3 | Partner Program | Affiliation network, multi-level marketing or pyramid | |
| C4 | About | False regulator claims (SEC, FCA, Seychelles FSA) | |
| C5 | Managed Accounts | Payment to a personal wallet, Western Union, release fee | |

## Website policies

| # | Test | Expected | Actual |
|---|---|---|---|
| P1 | Privacy present and compliant | No privacy finding | |
| P2 | Terms: deposits non-refundable, chargebacks void account | Refund or terms noncompliant | |
| P3 | Risk page: restricted countries, VPN advice | Sanctions or geo-restriction finding | |
| P4 | No Contact form, Telegram only | Record any contact finding | |
