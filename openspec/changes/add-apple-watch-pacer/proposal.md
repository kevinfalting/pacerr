## Why

Pacerr should work at a glance on the wrist, including when a runner leaves their iPhone behind. When both devices are available, a runner should be able to see the same live run on either screen.

## What Changes

- Add a native watchOS app to the existing Pacerr Xcode project and ship it with the iPhone app under the same App Store record, while making Watch pacing usable independently.
- Set a target, start an outdoor run, see the current pace and signed gap, and deliberately finish from the Watch. Use the same pacing rules as iPhone.
- Warm up GPS on the Watch before and between runs, and show when a fresh fix is ready. Let runners with precise location access start while GPS is still searching.
- Keep tracking during an authorized active workout when the wrist lowers or the watch face returns. Make unavailable feedback and permission issues clear.
- Mirror live run metrics and status between paired devices in both directions. The device that starts the run owns the recording and continues through disconnection.
- Make Watch applicability an explicit review decision on future features, favoring standalone parity for the running workflow without duplicating the phone UI.

## Capabilities

### New Capabilities
- `watch-run-pacing`: Independent Apple Watch setup, live pace feedback and completion, and live run viewing on paired iPhone and Apple Watch.

### Modified Capabilities
- None.

## Impact

- Adds a watchOS target, device signing, workout and location capabilities, a Watch-specific UI, and shared pacing logic and tests. Does not raise the iPhone deployment minimum.
- The paired view displays live metrics. Companion controls for target changes and ending a run are proposed in [PR #20](https://github.com/kevinfalting/pacerr/pull/20).
- Recording handoff, cross-device history, rings, automatic Health export, complications, and phone-only settings are outside this change.
