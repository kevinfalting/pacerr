# Proposal

## Why

Entering a target pace with a keyboard takes extra taps. Runners also need to be able to express the same target in the units they prefer without calculating the conversion themselves.

## What Changes

- Replace the target pace text fields with scroll wheels.
- Offer pace (time per distance) and speed (distance per time) in unit pairs that support a whole value equivalent to 0.5–30 mph.
- Convert when the runner applies a format change. Speed uses one whole-number wheel, and tracking uses the rounded target shown. Switching back without editing restores the prior wheel value.
- Choose first-use pace units from the iPhone's measurement preference. Keep in-range saved targets and remember the last displayed value and units across launches.
- Use the chosen format for the active target and summary rates.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `run-pace-feedback` — Set and display the run target with scroll wheels and interchangeable rate units.

## Impact

Run setup, saved preferences, and the rate labels in the active run and summary will change. Location tracking, the signed feet gap, and total distance and elapsed time displays are outside this change.
