## Why

Pacerr should work at a glance on the wrist, without requiring a runner to carry or open the iPhone for a pace run.

## What Changes

- Add a native watchOS app to the existing Pacerr Xcode project and ship it with the iPhone app under the same App Store record, while making Watch pacing usable independently.
- Set a target, start an outdoor run, see the current pace and signed gap, and deliberately finish from the Watch. Use the same pacing rules as iPhone.
- Keep tracking during an authorized active workout when the wrist lowers or the watch face returns. Make unavailable feedback and permission issues clear.

- Make Watch applicability an explicit review decision on future features, favoring standalone parity for the running workflow without duplicating the phone UI.

## Capabilities

### New Capabilities
- `watch-run-pacing`: Independent Apple Watch setup, live pace feedback, and completion.

### Modified Capabilities
- None.

## Impact

- Adds a watchOS target, device signing, workout and location capabilities, a Watch-specific UI, and shared pacing logic and tests. Does not raise the iPhone deployment minimum.
- No app implementation in this proposal. Live mirroring, handoff, cross-device history, rings or automatic Health export, complications, and phone-only settings are not part of the first Watch feature.
