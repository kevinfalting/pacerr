## Why

Pace feedback is most useful when the runner can leave the phone at home and keep their eyes up. An optional Apple Watch tap can indicate drift without requiring Pacerr to speak or play a custom tone.

## What Changes

- Add a Watch haptics toggle and directional previews, independent of spoken and tone settings.
- Use the same optional Ahead and Behind boundaries and crossing rules as the audio proposal (#21), with no extra taps on GPS recovery, preference changes, or reconnection.
- Support local Watch-owned runs (#19); allow paired output (#20) only if the Watch can receive and play current cues under system rules without starting another workout.

## Capabilities

### New Capabilities
- `watch-pace-haptics`: Configurable, directional wrist cues for fresh pacing events.

### Modified Capabilities
- None.

## Impact

- Watch settings, shared pace-event rules, native haptic playback and signed physical Watch testing.
- Spec-only. No iPhone vibration, entitlement decisions, custom haptic engine, or changes to pacing measurements.
