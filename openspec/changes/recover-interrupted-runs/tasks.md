## 1. Persistence and History

- [ ] 1.1 Implement bounded atomic checkpoints, explicit Save for Later, and reconciliation by run ID.
- [ ] 1.2 Add History status and Resume, Finish as Partial, and confirmed Discard for eligible unfinished recordings.
- [ ] 1.3 Continue elapsed, distance, and target progress across explicit segments; require fresh measurements and preserve route gaps.
- [ ] 1.4 Keep ordinary lock, in-session Training pause, and final End Run distinct; label segmented results and preserve history and export privacy.

## 2. Verification

- [ ] 2.1 On an iPhone, test battery loss/reboot, force quit, ordinary lock, deliberate stop, recovery later at a different location, and unavailable GPS.
- [ ] 2.2 Test duplicate Resume taps, a different run already active, repeated interruptions, local write failures, stale checkpoints, and finalization of one History record.
- [ ] 2.3 Measure the checkpoint loss window and overhead; verify standalone Watch recovery when implemented, without the iPhone nearby.
