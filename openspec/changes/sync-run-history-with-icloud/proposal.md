## Why

Pacerr should preserve completed run history when runners replace a phone or use multiple iPhones. Device backup is not live history sync, and a successful finish must never depend on network availability.

## What Changes

- Add an explicit, default-off iCloud sync option for completed runs, including saved stats and the full saved GPS route when present. Explain what will upload, including existing local history and precise location, before enabling.
- Keep local history usable offline and report sync state, account unavailability, and pending deletions without implying that a local save reached iCloud.
- Restore previously synced history on another device using the same Apple Account after consent, deduplicate by run identity, and propagate deletion without resurrecting a stale copy.
- Keep transfers within the runner’s private Apple CloudKit database; do not introduce a Pacerr account, operator-run server, sharing, or sync of active workouts, settings, or diagnostics.

## Capabilities

### New Capabilities

- `run-history-sync`: Opt-in private iCloud synchronization, recovery, and deletion of saved runs.

### Modified Capabilities

None.

## Impact

Depends on the local-history change `persist-run-history` for durable completed records, IDs, routes, and local deletion. This proposal can be reviewed independently; implement after that storage contract exists. Impacts the iOS app target signing, history/settings UI, release privacy review, and signed two-device verification. No change to iOS 17 minimum.
