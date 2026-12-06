## Why

Runners can practice race-day decisions without traveling to the course. A race rehearsal should explain what to do at a planned point, without confusing the race's terrain with the ground the runner is on.

## What Changes

- Extend an optional planned-splits run with short, distance-based rehearsal notes.
- Preview pacing segments and checkpoints before Start. During the run, offer compact prompts only at measured checkpoints and review actual execution against the plan afterward.
- Keep the normal setup unchanged, support offline rehearsal, and keep course import, navigation, and elevation modeling out of scope.

## Capabilities

### New Capabilities

- `race-day-rehearsal`: Rehearse a distance-based race plan and its decision checkpoints on another route.

### Modified Capabilities

- None.

## Impact

Planned pace splits (#30) is an implementation dependency, not a review dependency. This proposal adds notes and execution review, not another pacing engine. Measured-track laps (#28), ghost racing (#24), and finish estimation (#27) remain separate. No app code, data collection, or paywall is introduced.
