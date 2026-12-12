## Why

A runner should be able to try the real Pro tools on several runs before paying once. An explicit trial should never turn into a charge or hide data the runner created.

## What Changes

- Offer an optional 14-day trial when a runner visits Pro settings or attempts a Pro-only action outside a run, not at installation.
- Before redemption, show the duration, what stops working afterward, the localized price of permanent Pro, and that nothing is billed automatically.
- Restore remaining time on eligible Apple devices and return to the free tier without interrupting any active run.

## Capabilities

### New Capabilities

- `pro-trial`: Start, restore, and expire temporary access to Pacerr Pro.

### Modified Capabilities

- None. Depends on the one-time upgrade in PR #33 and preserves its free-tier and privacy boundaries.

## Impact

- App Store Connect and StoreKit trial product, Pro access evaluation, and iPhone presentation. No subscription, new account, backend, or run-data collection.
