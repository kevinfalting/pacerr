## 1. Run model and measurement

- [ ] 1.1 Represent run mode independently of lifecycle and make the active and completed targets conditional.
- [ ] 1.2 Implement a recent measured rate using accepted sample timestamps and distances, with freshness, stationary movement, and interruption handling.
- [ ] 1.3 Confirm authorized background tracking behaves the same in both modes.

## 2. iPhone flow

- [ ] 2.1 Add a compact setup selector while preserving the default target flow and saved target.
- [ ] 2.2 Show the neutral current rate, status, elapsed time, and distance. Support live unit changes without resetting the run.
- [ ] 2.3 Show target-free summaries and preserve the existing target summary and average behavior.

## 3. Verification

- [ ] 3.1 Unit-test recent versus average rate, metric/imperial and speed formatting, no usable data, stationary movement, stale fixes, and recovery.
- [ ] 3.2 UI-test target-free setup, finish without a target, preserving the saved target, and existing target-run regression.
- [ ] 3.3 On a physical iPhone, check readability, pace stability and responsiveness, and lock/unlock with authorized background tracking.
