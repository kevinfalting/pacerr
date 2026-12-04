# Proposal

## Why

Pacerr waits until Start Run to request location updates, so runners can begin moving before the app has a usable fix. They also cannot tell from setup whether their location is ready.

## What Changes

- Start foreground location preparation when Pacerr opens or returns to setup, and keep it ready after ending a run, including on the summary.
- Show a compact GPS readiness indicator at the top of setup, active run, and summary. Base it on the quality and freshness of Core Location fixes, not estimated satellite signal bars.
- Keep tracking pace, distance, and elapsed time during an active run when Pacerr is backgrounded or the iPhone is locked. Outside an active run, GPS preparation is foreground-only.
- Keep preparation time and movement out of recorded runs. Continue to allow an authorized runner to start while GPS is still searching.
- Bound idle preparation to limit battery use. Keep passive preflight foreground-only, do not surprise people with permission prompts on launch, and explain the distinction between preparing a fix and tracking a run.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `run-pace-feedback` — Prepare and communicate location readiness before and between runs without changing what counts toward a run.

## Impact

Affects the location manager lifecycle, the three run screens, permission messaging, and run lifecycle tests. No new location authorization level, background warm-up, route storage, location telemetry, pace-math change, or pause/resume feature.
