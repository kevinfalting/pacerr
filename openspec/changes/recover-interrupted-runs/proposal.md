## Why

If iOS terminates Pacerr or a recording session ends unexpectedly, a runner should be able to keep the part the app actually captured. Ordinary backgrounding and a locked screen are not interruptions.

## What Changes

- Keep a small, durable private checkpoint as a run progresses.
- On the recording device, offer to save the recoverable portion as an explicitly labeled partial run or discard it. Do not resume a terminated run automatically.
- Preserve recorded timing, target, and measurements without filling elapsed downtime, bridging missing GPS points, or fabricating totals.

## Capabilities

### New Capabilities
- `interrupted-run-recovery`: Checkpoint and resolve incomplete recordings without affecting normal completion.

### Modified Capabilities
- None.

## Impact

- Implementation depends on local run history (#9) and preserves target edits if available (#11). Independently reviewable against main.
- Watch applicability: adapt for standalone Watch runs with separate lifecycle and device verification (#19). The iPhone implementation must not be a prerequisite for recovering a Watch recording.
- Checkpoints are not history, sync, export, or Health records. This proposal adds no automatic publication of recovered partial runs.
