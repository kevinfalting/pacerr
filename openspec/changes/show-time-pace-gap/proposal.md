## Why

Distance ahead or behind is intuitive at a glance, but seconds are often more helpful when training for a timed goal. Let the runner choose one value, or opt into seeing both, without making the default live view busier.

## What Changes

- Add Distance, Time, or Both to the Ahead/Behind display preference. Keep Distance-only as the default; Both can favor either value or give them equal emphasis.
- Format the existing measured gap as time at the current target pace. Do not change the underlying pacing calculation, pace target, or cue thresholds.
- Apply the preference immediately during a run and persist it for later runs.

## Capabilities

### New Capabilities
- `pace-gap-display-format`: Display a live pacing gap in distance or equivalent time.

### Modified Capabilities
- None. The existing pacing engine and measurement rules continue to apply.

## Impact

- Existing Settings and active-run number rendering, shared conversion and accessibility tests, and a compact Watch adaptation.
- No new run modes, finish-time prediction changes, app code, or paywall.
