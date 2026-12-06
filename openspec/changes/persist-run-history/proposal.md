## Why

Pacerr holds a completed run in memory. Leaving its results screen or relaunching the app loses the result, and the app does not retain the route. Runners should be able to revisit what they ran even without a network connection or account.

## What Changes

- Save each ended run durably on the device, including a timer-only result when no usable distance segment was recorded.
- Store the original target and completed statistics, plus timestamped GPS route samples and quality metadata accepted during the active run. Keep location preparation out of history.
- Add Run History so the runner can reopen completed results or delete an individual run and its route.
- Give each run a stable identity and use a versioned data model independent of iCloud or the platform’s local database.
- Offer explicit offline backup and restore through a documented Android-compatible Pacerr file, preserving complete records, routes, and measured progress.

## Capabilities

### New Capabilities

- `run-history`: Offline storage, retrieval, and portable backup/restore of recorded runs.

### Modified Capabilities

None. Existing live measurements and finish/results presentation continue to apply.

## Impact

Affects the run-finalization flow, local persistence, and navigation from setup to history and saved results. Routes remain private unless the runner explicitly exports a backup. No automatic transfer, account, or telemetry is introduced. Automatic sync, GPX/activity sharing, maps, and interrupted-run recovery are separate.
