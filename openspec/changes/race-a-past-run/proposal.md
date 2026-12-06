## Why

Runners can use an earlier Pacerr run as a personal benchmark without repeating the route, following a single average pace, or giving a service their location.

## What Changes

- Add an optional Race Past Run action for an eligible, completed local run in history.
- Report a clearly labeled ghost gap: current measured progress minus the reference distance at the same elapsed time.
- Keep normal target pacing intact, with no fabricated result across missing readings or beyond the reference's finish.
- Define a platform-neutral, route-free elapsed/distance curve for replay. Watch applicability: adapt when local history is available on the Watch; a Watch replay must work without a nearby phone.

## Capabilities

### New Capabilities
- `past-run-ghost`: Compare an active run against a finished local run at equal elapsed time.

### Modified Capabilities
- None.

## Impact

- Local history (#9) is an implementation dependency, not a review prerequisite. If historical data cannot establish a reliable profile, the saved run remains reviewable but not raceable.
- No export/import, network or social features, paywall, app implementation, new public data collection, or sharing of route coordinates in this proposal.
