## Why

Some runners know the distance and time they want, not the corresponding pace or speed. Explore a small optional shortcut for that case without turning Pacerr into a race planner or complicating the usual setup.

## What Changes

- Keep the existing pace and speed controls and defaults. Sketch a compact, optional Distance + Time helper in run setup; review placement and value before implementation.
- Preview the equivalent target in the selected rate format. Applying a valid conversion uses the existing target and does not start tracking.
- Treat distance and duration as calculator inputs only. No countdown, automatic finish, race or PT scoring, or new workout type.

## Capabilities

### New Capabilities
- `distance-time-target`: Derive the ordinary run target from an optional distance and elapsed time.

### Modified Capabilities
- None.

## Impact

- iPhone run setup, existing target conversion, and validation tests.
- Watch applicability (#19): defer the extra form for the first Watch release. Keep existing standalone Watch target setup; revisit a compact wrist-first helper only if needed.
