## 1. Record and Sync Boundaries

- [ ] 1.1 Integrate with `persist-run-history` and version the private payload, including stable UUID, stats, optional ordered route, and deletion metadata.
- [ ] 1.2 Preserve local completion and recovery independent of network; fault-test upload and fetch failures, duplicate events, and partial or long routes.

## 2. Private iCloud Adapter and Controls

- [ ] 2.1 Add signed iCloud capability, dedicated private zone and remote notification background support without loosening location permissions.
- [ ] 2.2 Implement the account-scoped sync adapter and restart-safe reconciliation for uploads, imports, and deletion.
- [ ] 2.3 Add default-off consent, enable/disable controls, and truthful pending, synced, and unavailable states.
- [ ] 2.4 Verify account isolation, stale callbacks, sign-out, permission revocation, deletion of route payloads, and offline deletion replay.

## 3. Release Verification

- [ ] 3.1 Check privacy copy, CI privacy assertions, App Store disclosure, and absence of route diagnostics.
- [ ] 3.2 On two signed iPhones using the same Apple Account, save in airplane mode, reopen the run locally, reconnect and verify exact stats and route on the second phone; repeat with timer-only history and fresh-device recovery.
- [ ] 3.3 Exercise offline deletion and rejoin, a second unrelated Apple Account, and opt-out/re-enable; verify no duplicates or leaked routes.
- [ ] 3.4 Deploy the tested schema to production as an authorized release step and verify signed distribution-build sync before publishing.
