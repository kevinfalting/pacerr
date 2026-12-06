## 1. Local run store

- [ ] 1.1 Define the versioned saved-run and route format, stable UUID, elapsed and wall-clock timestamps, and canonical measurements.
- [ ] 1.2 Implement private local storage with atomic save/delete and idempotent write retries. Load list summaries without loading every route.

## 2. Record and finish

- [ ] 2.1 Capture accepted in-run fixes and route continuity boundaries without changing distance or pace math or retaining preparation fixes.
- [ ] 2.2 Freeze the snapshot at finish, save timer-only outcomes too, and distinguish successful saves from retryable failures without creating duplicates.

## 3. History experience

- [ ] 3.1 Add history navigation from setup; present newest runs first and a clear empty state.
- [ ] 3.2 Reopen the existing completed results with stored values and current display preferences, and allow confirmed deletion of a run and its associated route.

## 4. Verification

- [ ] 4.1 Test atomic writes, save failure/retry, missing pace, stable identity, delete/cancel, and durability across store reopen.
- [ ] 4.2 Test retained timestamped route fixtures covering warm-up, rejected and delayed samples, a genuine GPS gap, and foreground/background delivery.
- [ ] 4.3 Verify an offline save/relaunch, a unit or target change, and saved-run reopening in the iOS Simulator.
