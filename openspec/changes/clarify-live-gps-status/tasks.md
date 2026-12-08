## 1. Availability states

- [ ] 1.1 Derive initial waiting, live, interrupted, and permission-blocked pace states from the tracker with one authoritative freshness policy.
- [ ] 1.2 Present accessible and distinct waiting and interruption messages while preserving setup readiness, elapsed time, measured distance, and End Run.
- [ ] 1.3 Ensure pace is withheld on expiry without a new callback and is restored only after a newly accepted in-run segment.

## 2. Verification

- [ ] 2.1 Test fresh baseline without a segment, loss after live pace, stale expiry without callbacks, and reacquisition across valid and rejected samples.
- [ ] 2.2 Verify permission changes take precedence and returning from lock or background never shows expired pace as current.
