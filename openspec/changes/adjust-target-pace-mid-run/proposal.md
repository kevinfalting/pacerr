## Why

A target picked before a run may feel too fast or too slow once the runner settles in. The runner should be able to tune it without ending the run, starting over, or having to open general Settings.

## What Changes

- Let runners change the target from the active-run screen with a quick, accessible control; exact placement remains open for review.
- Apply each confirmed target from that point forward. Preserve actual progress, the existing pace gap, and the next-run preset.
- Keep the starting target and in-run changes distinguishable in results. No history storage, audio cues, or new GPS behavior is included.

## Capabilities

### New Capabilities
- None.

### Modified Capabilities
- `run-pace-feedback`: Edit a target mid-run, compare progress against changing targets, and show the target changes in the current run's summary.

## Impact

- Active-run view and rate editor, run tracker and gap calculations, post-run target presentation, and app/unit tests.
- Coordinate with the visual pace and finish drafts (#6 and #7) without requiring them; preserve rate display behavior and GPS quality rules.
- If local history (#9) and sync (#10) are implemented, extend their completed-run payload to preserve target changes; do not add storage or iCloud scope here.
