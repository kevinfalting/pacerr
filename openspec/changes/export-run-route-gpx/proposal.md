## Why

Runners may use Pacerr for pacing but keep their workouts elsewhere. They should be able to take a recorded route with them in a file that other apps can import, without signing in to or linking those apps.

## What Changes

- Add manual, offline GPX export from completed run results, including results reopened from Run History.
- Export the recorded coordinates and original timestamps, preserving route segments across GPS interruptions.
- Explain that the file contains precise locations, and hand it to the iOS share sheet only when requested. Include the ability to save it to Files.
- Explain when a route is unavailable instead of exporting an empty or invented track.

## Capabilities

### New Capabilities
- `run-route-export`: User-initiated GPX export from a completed run.

### Modified Capabilities
- None.

## Impact

- Uses the completed route data contract proposed in #9, including timestamped accepted route points and segment boundaries. This proposal is up for independent review; implementation depends on access to that completed-run data.
- No changes to GPS capture, HealthKit, iCloud, export of bulk history, partner accounts, or automatic upload.
