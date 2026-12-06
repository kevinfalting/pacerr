## Why

Runners should be able to add a Pacerr workout to Apple Health without having to record their run twice. Some want control over each write; others want future runs saved automatically.

## What Changes

- Add an Apple Health setting with Manual (default) and Automatic (explicit opt-in) modes.
- Let runners save a completed run from its results or history. Automatic mode applies only to eligible runs recorded on this device and completed after enabling it.
- Write the workout and, with separate consent and authorization, its recorded route. Keep local run history usable regardless of Health access or export outcome.
- Avoid repeated Pacerr writes of the same workout and show actionable status when the workout or route could not be written.

## Capabilities

### New Capabilities
- `apple-health-workout-export`: Permission-aware manual and automatic export of completed Pacerr workouts and optional routes.

### Modified Capabilities
- None.

## Impact

Implement after local run history ([#9](https://github.com/kevinfalting/pacerr/pull/9)); this is an implementation dependency, not a review dependency. Requires HealthKit capability, appropriate purpose text, and signed iPhone verification. Does not include GPX, reading other apps' health data, or bidirectional sync.
