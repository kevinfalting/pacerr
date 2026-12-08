## Why

A signed distance alone asks a runner to interpret a number and a background color while moving. Small changes near zero can also make the display feel more urgent than the underlying progress warrants.

## What Changes

- Add a short, visible pace status alongside the large signed distance gap: Ahead, On target, or Behind.
- Keep the status steady through small fluctuations around the target and communicate it without relying on background color.
- Preserve the neutral waiting and location-access states instead of presenting a pace verdict when feedback is unavailable.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `run-pace-feedback`: Make active pace status explicit, accessible, and stable near the target.

## Impact

The active-run display and presentation logic change. The pacing calculation, GPS quality rules, target, selected units, and completed-run stats do not. Audio, haptics, and lock-screen controls are out of scope.
