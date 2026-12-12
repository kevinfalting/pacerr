## Why

A friend should be able to race a run at a different time and place without receiving the original route or creating a Pacerr account. A small, portable ghost is the simplest way to share only what the comparison needs.

## What Changes

- Generate and explicitly share a route-free pace-ghost file from an eligible saved run through the system share sheet.
- Import and preview a valid ghost without a network connection, then make it available as a selectable replay opponent.
- Use one documented format on iPhone and Android. Preserve elapsed-time and cumulative-distance gaps while leaving out the original route and personal metadata.

## Capabilities

### New Capabilities
- `pace-ghost-sharing`: Export, preview, validate, and import a route-free replay profile.

### Modified Capabilities
- None.

## Impact

- Depends on local run history (#9) and the normalized replay curve from `race-a-past-run`; remains independently reviewable.
- Adds a portable file boundary and local imported-ghost storage. No account, tracking, Pacerr server, or live networking.
- Separate from GPX (#12), a personal history backup, and famous-athlete catalog content. No payment policy in this change.
