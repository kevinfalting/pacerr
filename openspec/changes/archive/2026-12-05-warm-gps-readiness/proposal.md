# Proposal

## Why

Pacerr waits until Start Run to check location permission and request location updates, so runners can begin moving before the app has a usable fix. They also cannot tell from setup whether their location is ready. While GPS acquires the first usable fix, the pace target advances even though no distance can be recorded, so the first pace comparison can show an artificial deficit.

## What Changes

- Check location access at startup and request When In Use authorization if undecided. Require Location Services and Precise Location to start a pace run. Keep setup and app settings accessible, with an explanation and a path to iOS Settings when access is missing. On relaunch after denial, show a dismissible reminder with the same Settings shortcut.
- Start foreground location preparation when Pacerr opens or returns to setup, and keep it ready after ending a run, including on the summary.
- Show a compact GPS readiness indicator at the top of setup, active run, and summary. Base it on the quality and freshness of Core Location fixes, not estimated satellite signal bars.
- Keep tracking pace, distance, and elapsed time during an active run when Pacerr is backgrounded or the iPhone is locked. Outside an active run, GPS preparation is foreground-only.
- Keep preparation time and movement out of recorded runs. Let runners with precise access start while GPS is still searching. Show that pace is unavailable until an accepted segment supports a reading.
- Start the pace comparison at the first GPS fix that contributes to a valid distance segment. Use the same start for average pace and keep the elapsed run timer anchored to Start Run.
- Bound idle preparation to limit battery use. Explain the distinction between preparing a fix in the foreground and tracking an active run.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `run-pace-feedback` — Require precise access before starting a run, show GPS readiness before and between runs, and exclude initial GPS acquisition from pace measurements.

## Impact

Affects the location manager lifecycle, the three run screens, permission messaging, and run lifecycle tests. Pace comparisons and average pace use a GPS-based start time. Existing unit preferences and pace smoothing stay the same. When In Use remains the requested authorization level. Background warm-up, route storage, location telemetry, and pause or resume remain out of scope.
