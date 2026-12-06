## Why

While running, a pace target may prove too easy or too hard. Reaching for the phone to adjust it interrupts the run. Siri should be able to apply one predictable, runner-chosen adjustment, like a podcast skip button.

## What Changes

- Add Siri actions to make the active Pacerr target faster or slower by one configured step.
- Add a persistent Pace Adjustment Step in the existing Settings, available during a run. Propose 5, 15, or 30 seconds per mile (or equivalent), defaulting to 15.
- Read back the committed target, or clearly report why it did not change. Preserve run progress and the next-run preset.

## Capabilities

### New Capabilities
- `siri-pace-adjustment`: Change an active target by voice using a runner-configured step.

### Modified Capabilities
- None.

## Impact

- Uses native App Intents and the active target update behavior proposed in #11. This is an implementation dependency, not a stacked review.
- Separate from the launch action in #14 and from asking Siri for the live gap. No automatic cues, general AI control, or app code in this proposal.
