## 1. Paired recording and controls

- [ ] 1.1 Prototype live messaging in both directions on physical paired devices; document foreground, background, and supported OS reachability.
- [ ] 1.2 Model run ownership, revisioned live snapshots, command expiry, deduplication, acknowledgements, and reconnect reconciliation.
- [ ] 1.3 Implement companion views and confirmed target and end actions on iPhone and Watch with no duplicate recording or private route payload.

## 2. Verification

- [ ] 2.1 Test discovery, one-owner behavior, stale snapshots, out-of-order and duplicate messages, lost acknowledgements, and independently started offline runs.
- [ ] 2.2 On paired devices, start on each side in turn and use the other screen to follow pace, change the target, and finish; verify one result and unchanged standalone operation.
- [ ] 2.3 Test a locked recording iPhone, backgrounded Watch, and disconnect/reconnect in both directions. Confirm unavailable commands are neither reported as success nor applied on reconnect.
