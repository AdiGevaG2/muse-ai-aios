# Atlas Data Hierarchy: Organization, Merchant, Portfolio, Scan

Source: PM (Adi Geva), 2026-11-27. Matches the Atlas code: snoozes, ignores, disputes, and comments are stored under portfolio + merchant (`/api/v1/portfolios/{portfolioId}/merchants/{merchantId}/...` in mlrc-bff-2.0), and the finding ID includes the portfolio's product (`FindingEntityV2`, mlrc-finding).

Read this before writing any requirement that touches merchants, portfolios, scans, findings, or actions on findings.

## The hierarchy

```
Organization
└── Merchant                  (organization level)
    └── Portfolio association (one merchant, one or more portfolios)
        └── Scans             (Onboarding, Monitoring, or ad-hoc)
            └── Findings
                └── Actions   (decision, snooze, ignore, dispute, comment)
```

1. A merchant is an entity at the organization level.
2. A merchant is associated with one or more portfolios.
3. Once a merchant is associated with a portfolio, scans run for it there. A scan is an Onboarding scan, a Monitoring scan, or an ad-hoc scan.
4. Every scan belongs to one organization, one merchant, and one portfolio. A scan has no connection to any other portfolio.
5. Each portfolio gets its own scans. A merchant in portfolios Z and X has scan A in Z and scan B in X, and the two scans are not connected.
6. Findings come from a scan, so they belong to that portfolio too.
7. Anything scoped to merchant + portfolio is not cross-portfolio. This covers decisions, snoozes (finding or URL level), URL ignores, disputes, comments on findings, and comments on URLs. An action in portfolio Z never shows in, or carries to, portfolio X.

## What this means for requirements

- Adding a merchant to another portfolio starts it there with no scans, no findings, and no decisions, snoozes, ignores, disputes, or comments from its other portfolios.
- Removing a merchant from one portfolio does not change its scans, findings, or actions in its other portfolios.
- Never write a requirement that shares or copies scans, findings, or actions between portfolios unless the PM states that as a new behavior.
- Within one portfolio, Onboarding and Monitoring are separate products, so the same evidence gets a different finding ID in each. Matching a finding across scan types in the same portfolio is not automatic. See the open question in the Ad-hoc Scans and Merchant Page Tabs mini PRD.
