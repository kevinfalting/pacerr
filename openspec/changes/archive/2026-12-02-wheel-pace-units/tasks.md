# Tasks

## 1. Rate conversion and saved preferences

- [x] 1.1 Add shared conversion and rounding for all supported pairs. Verify 10:00/mi displays 6 mph or 6:13/km and tracking uses the displayed rate. Cover whole-number speed, whole-second pace, halfway rounding, and the positive minimum with Swift unit tests.
- [x] 1.2 Derive first-use defaults and number formatting from iPhone settings. Verify US, UK, and metric measurement settings, including a system override, and verify saved choices take precedence after changing the device preference.
- [x] 1.3 Persist the last displayed wheel value, format, and conversion reference. Verify relaunch restores the rounded target and units, switching back after relaunch recovers the earlier value, and a legacy 8:05/mi remains 8:05/mi on a metric device.

## 2. Wheel setup

- [x] 2.1 Replace keyboard input with accessible whole-number wheels and selectors for rate direction, distance, and time. Verify minute and second scrolling, whole speed values, the equivalent range of 0.5–30 mph, and that a total of zero cannot be selected.
- [x] 2.2 Wire unit changes to convert from the last edited rate and track to the rounded wheel value. Verify repeated switches recover the original value and editing a converted value makes it the basis for later conversions.

## 3. Run integration

- [x] 3.1 Capture the selected format at run start and use it for active target, summary target, and average. Verify an unavailable average remains unavailable and the signed live gap still appears in feet with its current color behavior.
- [x] 3.2 Run the setup-to-summary flow in Simulator with a speed target that required rounding and simulated GPS. Verify the tracked goal matches the rounded speed, the rate labels use the chosen format, and Done returns to setup with the same displayed target.
