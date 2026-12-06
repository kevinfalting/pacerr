## Why

A route map makes a good keepsake, but sharing one can give away where a run began or ended. A Run Postcard lets a runner share the rhythm of a completed run without sharing where it happened.

## What Changes

- Add an optional Run Postcard action to saved run details on iPhone, not to the live run or standard finish flow.
- Render an abstract pace graphic and, when sufficient data exists, a short silent animation on-device. Preview the exact artifact before explicitly sharing it through the system sheet.
- Keep GPS geometry, identity, health data, and absolute timestamps out of the artifact, including its metadata. Do not require an account, backend, or connectivity.

## Capabilities

### New Capabilities
- `run-postcard`: Create and optionally share a route-free visualization of a saved run's pace pattern.

### Modified Capabilities
- None.

## Impact

- Depends on the saved-run history model and its coverage-marked trajectory; it does not depend on iCloud, HealthKit, or a GPX export.
- Unlike GPX (#12), the postcard is for viewing, not importing a route. Unlike a ghost (#25), it is not a reusable pacing opponent.
- iPhone owns preview and export; watchOS does not acquire a new action. The renderer input is platform-neutral for future Android use.
