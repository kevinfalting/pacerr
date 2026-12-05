## 1. Preferences and formatting

- [x] 1.1 Add a shared persistent settings model and migrate saved rate choices without changing existing targets.
- [x] 1.2 Add and test display conversions for measured distance, signed gap, and rates from canonical run values. Verify round trips, unavailable values, and unit-specific zero.

## 2. App-wide Settings

- [x] 2.1 Add the Settings gear and shared page on setup, active run, and summary; move format and unit controls from setup.
- [x] 2.2 Bind each screen to current preferences while preserving the setup draft and the tracker’s active or completed run.
- [x] 2.3 Verify tap target, contrast, VoiceOver, Dynamic Type, and coexistence with the system location settings shortcut.

## 3. Verify behavior

- [x] 3.1 Add tests for new-install defaults, upgrades, and persistence after relaunch.
- [x] 3.2 Extend the iOS Simulator run flow to change units on all three screens, verifying that the clock, target, and recorded measurements are not reset.
- [x] 3.3 Run strict OpenSpec validation, Swift tests, and the iOS Simulator smoke test.
