## Goals / Non-Goals

**Goals:** Open either paired app to review the existing run, change its target, or end it with confirmation. Ensure both directions work while the recording device is not frontmost. Ensure the recorder is usable with no phone, Watch, or internet connection to the companion.

**Non-Goals:** Transferring GPS or timer ownership, merging two independently recorded runs, auto-starting from another device, synchronized routes or history, and adding pause or resume. Watch controls are deliberately smaller than the phone UI.

## Decisions

- **One authority per run.** The device that starts the run owns the timer, accepted measurements, target schedule, and completion. The companion uses a stable run identity and revisioned snapshots; it does not recompute live pace from its own GPS, silently start a second recording, or replace the owner's pace rules. If another device is known to be recording, offer its live view instead of an implicit second start.
- **Prove the transport on both platforms.** Apple's HealthKit workout mirroring starts from a primary Watch workout to iPhone; it does not establish the reverse iPhone-owned flow. Prototype Watch Connectivity for phone-owned snapshots and controls at the existing iOS minimum. For Watch-owned runs, compare that transport with the native mirroring channel. Use one shared run/action contract regardless. The companion may require the runner to open Pacerr; do not promise an automatically opened Watch screen or guaranteed lock-screen delivery.
- **Live read vs. commands.** A current snapshot carries only run metrics and availability, not precise GPS points or Health data. Replace stale live values with a clear connection state. Controls target that exact run, have a unique action ID and short expiry, and only succeed once confirmed by the owner. A stale or unavailable companion cannot queue an End Run or target change for later. If the request may have been applied but the acknowledgement was lost, show an unconfirmed state and reconcile with fresh owner state.
- **Connection loss does not stop the run.** The original recorder continues according to its normal location permissions and platform behavior. Opening or reconnecting the companion needs a fresh snapshot before enabling remote controls. If two runs were deliberately started independently while disconnected, preserve both recordings without merging them or routing remote edits ambiguously.
- **Platform and Watch review.** Give the Watch the current pace, gap and essential controls, using native compact interactions. Keep settings management and history sync separate. Verify both directions on a physical paired iPhone and GPS-capable Watch, including a phone locked in a pocket and a Watch with its wrist lowered.

## References

- [Apple: Building a multidevice workout app](https://developer.apple.com/documentation/healthkit/building-a-multidevice-workout-app)
- [Apple: Transferring data with Watch Connectivity](https://developer.apple.com/documentation/watchconnectivity/transferring-data-with-watch-connectivity)
