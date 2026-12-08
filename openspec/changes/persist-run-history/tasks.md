## 1. Input model and measurement engine

- [ ] 1.1 Define exactly two logical tables: GPS observations and run events; share run UUID and sequence, and put timing and initial target in Start/Finish event payloads.
- [ ] 1.2 Extract deterministic measurements from tracking without changing the existing algorithm; feed the same engine live and replayed inputs.
- [ ] 1.3 Capture active-run observations before measurement filtering and retain enough timing and order to replay delayed fixes and explicit breaks.

## 2. Local history

- [ ] 2.1 Implement local-only storage with atomic save/delete and retry using the same UUID. Do not persist computed stats, accepted segments, or a progress stream.
- [ ] 2.2 Index Finish events by timestamp for History, and both tables by run UUID and sequence for replay on demand in current units.
- [ ] 2.3 Verify offline finish, relaunch, timer-only runs, GPS gaps, explicit interruptions, prospective target changes when supported, and failure/retry.

## 3. Portable backup

- [ ] 3.1 Implement the documented v1 JSON Schema and cross-stream validation rules; use the checked-in fixtures for platform-neutral tests.
- [ ] 3.2 Add explicit backup and restore with privacy disclosure, validation, ID deduplication and conflict reporting.
- [ ] 3.3 Test round trips, invalid files, and replay with identical versus improved algorithms without changing stored observations.
