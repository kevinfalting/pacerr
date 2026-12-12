## Why

An iPhone runner should be able to glance at their pace gap without unlocking the phone or interrupting a run.

## What Changes

- Show the active iPhone run's elapsed time and available pace gap in a local Live Activity on the Lock Screen and, where available, Dynamic Island.
- Show when the pace reading is unavailable or expired. Tap to return to the same run without changing it.
- Keep location data out of the Live Activity. Tracking continues when the surface is disabled, dismissed, or unavailable.

## Capabilities

### New Capabilities
- `lock-screen-pace`: Read-only local pacing glance for iPhone.

### Modified Capabilities
- None.

## Impact

Adds an ActivityKit/WidgetKit surface to the existing iPhone app without raising its iOS minimum. No app-server push, Apple Watch dependency, or run controls on the Lock Screen. Complementary to #6, #8, and #19.
