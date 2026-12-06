## Why

Pacerr holds a completed run in memory. Leaving its results screen or relaunching the app loses the result, and the app does not retain the route. Runners should be able to revisit what they ran even without a network connection or account.

## What Changes

- Save each ended run durably on the device, including a timer-only result when no usable distance segment was recorded.
- Store the original target and completed statistics, plus timestamped GPS route samples and quality metadata accepted during the active run. Keep location preparation out of history.
- Add Run History so the runner can reopen completed results or delete an individual run and its route.
- Give each run a stable identity and use a versioned data model so future sync can reuse the same local records.

## Capabilities

### New Capabilities

- `run-history`: Offline storage and retrieval of completed runs, statistics, and recorded routes.

### Modified Capabilities

None. Existing live measurements and finish/results presentation continue to apply.

## Impact

Affects the run-finalization flow, local persistence, and navigation from setup to history and saved results. The app keeps routes inside its local data; no app-managed sync, sharing, or telemetry is introduced. A map, export, recovery of previously discarded runs, and recovery of unfinished runs after a crash are out of scope.
