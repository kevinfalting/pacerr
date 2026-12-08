## Why

Sometimes a runner just wants to glance at how fast they're going, not hold a goal pace. Pacerr currently requires a target and makes the comparison the center of every run.

## What Changes

- Add **Current Pace** as an optional, free mode on iPhone. Select it before a run and start without setting a pace.
- Show the recent measured pace or speed as the large primary value, with elapsed time and distance secondary. No target, gap, comparison colors, or comparison cues.
- Keep the target-based flow as the default. Preserve the saved target when using Current Pace.
- Show the normal summary without target fields. Distinguish unavailable pace from a real reading.
- Out of scope: changing modes mid-run, a new GPS permission policy, Apple Watch, Lock Screen, or changes to history storage in this proposal.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `run-pace-feedback`: Track a run without a target, display the current measured rate, and show a target-free summary.

## Impact

iPhone setup and active-run views, run tracker and measurements, rate formatting, completed summary, and corresponding unit and UI tests. No new service, data collection, or account.
