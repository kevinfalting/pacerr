## Context

`RunTracker.end()` currently builds an in-memory `RunSummary`; `clearSummary()` drops it. `RunMeasurements` retains only the prior fix and pace-calculation state. The tracker already distinguishes preparation fixes from active-run fixes and uses a separate boundary when an interruption forces a new baseline.

## Goals / Non-Goals

**Goals:** Local-first completed-run history, an unchanged measurement contract, and a local persistence format suitable for schema evolution, and a portable full-history backup format independent of Apple or Android storage.

**Non-goals:** Changing the live GPS or pace algorithm, revising how End Run is triggered or how results are laid out, reconstructing old results, persisting in-progress runs across a process restart, maps, GPX export, sharing ghosts, HealthKit, automatic cross-platform sync, and any Pacerr-managed network transfer.

## Decisions

1. **Freeze and save once on finish.** Assign a UUID at run start. On finish, take a value snapshot of the target, times, metrics, and route and stop modifying it. Write the summary and any recorded route data as one local transaction before marking the run saved. Keep the pending snapshot on a failed save and retry with the same UUID, including when the first write's outcome is uncertain. Do not show a successful save while that snapshot is unsaved or let ordinary navigation discard it silently. A force-quit before a successful transaction is not guaranteed recoverable.
2. **Store values, not labels.** Keep absolute start/end timestamps, monotonic elapsed seconds, canonical distance, exact original target and available average as numeric values, and an explicit unavailable state for missing pace. History reuses the completed results view and formats those values using current preferences, never the current target or newly calculated statistics.
3. **Preserve the route used by the measurement policy.** Capture ordered accepted baseline and segment endpoint samples from the active-run path only, including timestamp, latitude, longitude, and horizontal accuracy. Keep continuity boundaries when measurements restart. Do not keep pre-run/post-run, rejected, or out-of-window fixes; do not invent a line crossing a known gap. A timer-only run may have a baseline but no measured segment.
4. **Private local store.** Use an app-private, versioned store behind a narrow repository interface, with a local-only SwiftData configuration on the current iOS target as the preferred starting point. Keep identity independent of any database-generated ID. Query history summaries without loading route samples for every row. Use the app container’s data protection, and delete a run and its route in one operation after confirmation. No iCloud entitlements, Pacerr account, uploads, or logs with coordinates; OS-managed device backup policy is distinct from Pacerr sync.

5. **Keep a measured progress timeline.** Store elapsed time from the explicit start and cumulative measured distance through each accepted segment. Preserve coverage boundaries and no-measurement intervals; don't infer movement across them. Keep this projection independent of coordinates and available to future comparison features. Do not silently regenerate historical distances with a newer GPS filter.
6. **Separate backup format from storage.** Start with a documented, versioned UTF-8 JSON Pacerr file using stable run UUIDs, canonical units, time fields, explicit unavailable measurements, segment boundaries, and ordered samples. Include recorded progress and any routes and target changes supported by that schema. Do not serialize SwiftData IDs, Apple Account information, CloudKit internals, or preferences. Share language-independent fixtures that a future Android app can read and write with equivalent results.
7. **Make backup and restore explicit.** Warn that a full backup can contain precise routes and dates. Use the system file interface, work offline, and do not upload a file or write to Health as part of import. Preflight bounds, schema and records, deduplicate identical UUID records, and report differing same-ID records without overwriting. Unsupported versions or invalid files leave the existing store unchanged. Require an explicit, separate user decision for any future cloud sync of imported history.

## Risks / Trade-offs

- [Long route or slow disk stalls finishing] → Freeze a snapshot and perform the write off the UI's hot path; test a long route and a storage failure. Never report an incomplete save as success.
- [Confusing unavailable and zero] → Preserve the original no-pace result and distinguish an optional route from distance.
- [History becomes unbounded] → Load summaries independently of route payloads; provide intentional deletion rather than silent purging.
- [Future iCloud deduplication] → Preserve the same UUID through retries and schema migrations; defer remote conflict and deletion rules to the iCloud proposal. iCloud is optional Apple sync, never the only way to move history.
