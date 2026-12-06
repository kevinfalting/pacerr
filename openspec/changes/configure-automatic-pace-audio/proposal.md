## Why

A runner should be able to leave the phone in a pocket and hear when they drift far enough from the target to care, without constant coaching or interrupting music.

## What Changes

- Add optional audio cues in Settings: Off by default, Tones, or Spoken cues. Give Ahead and Behind separate distance thresholds and enable switches, plus a way to select and preview distinct short tones.
- Trigger once on a meaningful, fresh crossing of an enabled boundary, and rearm only after returning sufficiently inside it. Apply settings edits during a run without changing the run or triggering a cue just because a setting changed.
- Keep GPS-unavailable feedback silent. Keep the existing visual display and Siri queries independent.

## Capabilities

### New Capabilities

- `automatic-pace-audio`: Optional, configurable distance-gap cues during an active run.

### Modified Capabilities

- None.

## Impact

- Existing Settings, live gap availability, and iOS audio routing. Strong candidate for standalone Watch support, subject to a wrist-first design and device testing.
- No changes to pace calculation, GPS permissions, route or Health storage, or existing Siri scope.
