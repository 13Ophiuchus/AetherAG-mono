# Revenue model (draft decision record)

Status: draft. No stream below is live, and no code in this repository charges anyone. Tracker task GOV-002 owns the decisions recorded here.

## Where the numbers come from

The only stated model is section 9a of the AetherAG funding proposal. Its rates are planning assumptions, not validated prices, and its 2026 projection predates any billing capability. Validate every rate with prospective buyers before publishing it.

## Streams

| Product | Stream | Buyer | Basis in proposal | Status | Go-live gate |
|---|---|---|---|---|---|
| AetherAG | Credential issuance | Issuing organisations | About $0.60 per credential | Planned | AAG-022, AAG-023, AAG-024, legal review |
| AetherAG | Verification calls | Verifiers | About $0.05 per call | Planned | AAG-022, AAG-023, AAG-024, legal review |
| AetherAG | Enterprise licensing | Organisations | $0 to $20k+ per year by volume | Planned | GOV-002 licence choice, AAG-025 |
| AetherAG | Hosted edition | Organisations | Roadmap item | Not started | AAG-025 |
| AetherAG | Status hosting, support, service levels | Organisations | Not in proposal | Proposed | AAG-025 |
| AGWallet | Transaction facilitation | Wallet users | 0.25% | Planned | AGW-007, APP-005, legal review |
| AGWallet | Swap margin | Wallet users | 0.5% on about 30% of volume | Planned | AGW-008, legal review |
| AGWallet | Staking commission | Wallet users | 10% of yield | Planned | AGW-008, legal review |
| AGWallet | Fiat on/off-ramp | Wallet users | 1.5% | Planned | AGW-008, legal review |
| AGWallet | Premium subscription, white-label licensing | Users, partners | Not in proposal | Proposed | GOV-002 |
| Mail | Mailbox plans | Individuals, businesses | Not in proposal | Proposed | AAG-026 |
| Mail | Verified-sender credentials | Organisations | Not in proposal | Proposed | AAG-026 |

## Principles

- Prices and fee rates are configuration, never constants in source code.
- Metering stores counts and timestamps only. It never stores credential bodies, tokens, message content, subject identifiers or raw client addresses.
- A fee is never charged without showing the exact amount before the user signs.
- A stream stays disabled until a legal-review outcome for it is recorded under GOV-002.
- A revenue stream must not require AetherAG to take custody of user funds. If one does, it needs its own decision.
- Revenue features do not relax any production-release gate.

## Open decisions

1. Repository licence and the licensing model for enterprise tiers.
2. What the mail product sells: mailbox plans, verified-sender credentials, or both.
3. Regulatory status of taking fees on swaps, staking and fiat ramps, per jurisdiction.
4. Payment processor, tax handling and invoicing owner.
5. Whether the hosted edition is operated first-party.
