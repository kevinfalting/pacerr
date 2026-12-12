## Why

A dead battery, force quit, or intentional stop should not force the runner to give up the progress already recorded. A runner should be able to find that run in History and continue it later, without Pacerr counting the time or movement while it was stopped.

## What Changes

- Keep durable private checkpoints during recording. When the original session has ended unexpectedly, show its recoverable portion in History as Interrupted, without restarting it.
- Add a distinct Save for Later action for an intentional stop. History offers Resume alongside Finish as Partial and Discard for eligible Interrupted and Saved for Later runs.
- Resume the same run ID, original progress, and last effective target in a new recording segment. Keep gaps explicit, and do not change ordinary lock/background behavior or reopen an explicitly finished run.

## Capabilities

### New Capabilities

- `interrupted-run-recovery`: Checkpoint, suspend, continue, and resolve unfinished runs through History.

### Modified Capabilities

- None. This proposal uses the local history in PR #9 and coordinates with target changes (#11) and in-session Training pause (#36).

## Impact

- Private local history and active-run persistence. Resume begins on the recording device; cross-device handoff is not part of this change.
- Adapt the same flow for standalone Watch runs (#19) once available and test it on physical hardware. Do not depend on a paired phone.
