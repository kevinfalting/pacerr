## 1. Durable active-run checkpoints

- [ ] 1.1 Add private, bounded checkpoints of coherent active-run measurements under a stable run ID.
- [ ] 1.2 Reconcile active, interrupted, discarded, and already finalized runs, including failures before and after local history commit.

## 2. Recovery UI and verification

- [ ] 2.1 Offer Save Partial Run and Discard; label saved partials distinctly in history and results without exporting them automatically.
- [ ] 2.2 Test forced termination, real session interruption, normal lock/background, missing GPS, repeat relaunch, history save failure, and a crash immediately after a successful save.
- [ ] 2.3 Record measured checkpoint loss and write overhead on iPhone; document the standalone Watch adaptation and verify it on Watch when that version is implemented.
