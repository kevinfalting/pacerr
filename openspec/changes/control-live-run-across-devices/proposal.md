## Why

A runner may start on iPhone and put it away, or start on Apple Watch and later prefer the phone screen. Either paired device should be able to show and manage that same active Pacerr run without recording it twice or making standalone runs depend on the pair.

## What Changes

- Make phone-started runs visible and controllable on the Watch, and Watch-started runs visible and controllable on iPhone.
- Keep the device that starts the run as the recorder and authority. Mirror the pace, target, signed gap, elapsed time, distance, and run state without starting a second recording.
- Provide target editing and deliberate End Run from the companion when connected. Surface stale data, uncertain command outcomes, and reconnection clearly.

## Capabilities

### New Capabilities
- `paired-live-run-control`: Bidirectional companion views and controls for one active run at a time.

### Modified Capabilities
- None.

## Impact

- Depends on native standalone Watch pacing (#19) and active target editing semantics (#11). This proposal can be reviewed independently.
- Adds a paired-device state and control protocol, reconnect behavior, and physical device tests. No handoff of recording ownership, cross-device history, iCloud dependency, or app code in this proposal.
