## Why

A test-day run should keep counting through stops, but a training run may need an intentional break at a light or water stop. Let runners opt in to manual pausing without making continuous timing less reliable or changing the default.

## What Changes

- Keep Continuous as the default. Let runners explicitly choose Training (manual pause) during setup for that run only, for a simple target.
- Add accessible Pause and Resume to Training runs; allow End Run from either state. Exclude time and movement while paused from Training pace calculations.
- Clearly label active and total elapsed time in Training results. Preserve the existing Continuous results experience.

## Capabilities

### New Capabilities
- None.

### Modified Capabilities
- `run-pace-feedback`: Optional training pause and resume, while preserving continuous runs.

## Impact

- Run setup, tracking state, pace timing, results, and focused tests. Consider phone-free use on Apple Watch (#19).
- No auto-pause, advanced-mode pause, recording handoff, cross-device pause commands, or app implementation in this proposal.
