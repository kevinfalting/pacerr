## Why

Warm-up already tells the runner when GPS is ready, but the run screen needs to distinguish waiting for the first pace reading from losing one mid-run. A runner should never have to guess whether a pace number is still live.

## What Changes

- Keep the existing readiness indicator before Start Run, and clarify that a ready GPS fix is not the same as a usable pace segment.
- Explain when an active run is waiting for its first pace reading, when feedback is temporarily unavailable after tracking starts, and when authorization needs attention.
- Hide stale pace on signal loss, keep elapsed time and already measured distance, and resume live pace only on another accepted in-run segment.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `run-pace-feedback`: Add explicit GPS and pace availability transitions without changing GPS quality thresholds or valid pace presentation.

## Impact

Active-run view and tracker presentation state, GPS readiness integration, and deterministic transition tests. No background location behavior changes, audio or haptic cues, or route storage.
