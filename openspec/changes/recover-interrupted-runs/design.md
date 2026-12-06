## Goals / Non-Goals

Recover the most recent self-consistent data still on the recording device and label it honestly. Do not promise recovery of all samples, automatically resume a terminated session, reconstruct gaps, or change background tracking.

## Decisions

- Checkpoint each active run under its stable run identity using atomic local persistence and bounded writes. Store observed elapsed time at the checkpoint, the last verified recording time, target and applicable edit timeline, measured totals, and any accepted route points with continuity boundaries. Use a bounded checkpoint cadence and incremental route writes; measure the maximum expected loss and battery impact on device. Never rely solely on a termination callback.
- If the original session no longer exists, offer Save Partial Run or Discard. If the recording is still active on return, use the existing active-run UI instead. Do not calculate elapsed time using wall time since launch or count ambiguous post-checkpoint time as recorded.
- Save a partial run and consume its checkpoint together, or reconcile by run ID if a crash lands between those operations. The same principle applies if normal End Run already finalized the run. A write failure leaves the recoverable checkpoint available to retry, without creating a second record.
- Keep checkpoints in private app storage on the recording device. Exclude them from live companion messages, Pacerr cloud sync, diagnostics, route export, and Apple Health. Saved partials can appear in local history; each outward integration must separately decide whether and how to handle the partial label, never treating it as a normal completed workout by default.
- Adapt this design for the Watch after standalone Watch recording is available. Distinguish a still-active watchOS workout from one the system ended. Verify interruption and recovery independently on a physical Watch with the phone unreachable; never depend on moving the checkpoint to a phone.
