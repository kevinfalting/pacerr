## Context

`RunTracker.end()` builds an in-memory `RunSummary`, and `clearSummary()` drops it. Keeping accepted segments alone would bake in today's filtering decisions. If a later filter can use a point that the current filter rejects, replay needs that original observation.

## Decisions

1. **Exactly two logical tables.** Assign an app-generated run UUID at Start and use it on both tables. Do not create a separate Runs table, summary row, or stored projection.
   - **GPS observations:** run UUID, per-run sequence, captured timestamp, delivery timing when needed for replay, coordinates, horizontal accuracy, and measurement-relevant GPS metadata. Keep observations before measurement filtering but exclude warm-up, cooldown, and observations captured outside the run.
   - **Run events:** run UUID, per-run sequence, event timestamp, monotonic offset from Start, event type, and its input payload. Start carries the initial target or explicitly no target. Finish carries the end boundary. Neither a Start/Finish timestamp nor any event payload is duplicated on a separate record.
   - Use one sequence across both streams to make replay order unambiguous when timestamps coincide. Derive elapsed time from the recorded monotonic boundaries rather than GPS timestamps or wall-clock subtraction.
2. **Distinguish observations from user and OS events.** Preserve initial target intent or the absence of it. When supported, record each committed target change with its elapsed offset and exact new target, including deterministic ordering for simultaneous inputs. Record external discontinuities such as permission loss or an explicit pause/resume when supported; do not store algorithm-inferred segment boundaries as facts. A target edit applies forward, not to prior elapsed time. Current Pace has no target.
3. **One measurement engine.** Give the same engine live or stored events, preserving sequence and the relevant time inputs, rather than reading the clock or device state inside the engine. Keep its current behavior when extracting it. Replay computes the accepted route, gaps, distance, pace, splits, and coordinate-free elapsed/distance projection. No persisted totals, accepted/rejected flags, route segments, pace gaps, or duplicated progress stream. History uses the current algorithm after an update; results can change. In-memory presentation memoization is fine and must not survive a change of inputs or measurement logic.
4. **Private on-device database.** Prefer local-only SwiftData behind a repository interface. Query Finish events by descending timestamp to list completed runs. Read the corresponding Start event by run UUID if setup metadata is needed; load and replay both streams by run UUID only for results or other consumers. Index events by type and timestamp for listing and both streams by run UUID and sequence for retrieval. Freeze inputs at finish and commit them together; retries use the same UUID. Confirmed delete removes all inputs together. A force-quit before the successful write is not guaranteed recoverable. No iCloud setup or coordinate logging here.
5. **Portable input-based backup.** Use documented, bounded, versioned UTF-8 JSON for input schema and canonical units, not the algorithm version or database model. Export can contain precise observations that a calculated route omits; disclose this before sharing. Restore explicitly and offline, preflight records and bounds, deduplicate identical UUID/input records, report conflicts without overwriting, and leave existing history unchanged for invalid or unsupported files. Do not upload or write to Health. A future Android implementation can share fixtures for parsing and replay.

## Storage schema v1

These are the only two logical tables. Types below are logical types, not a commitment to SQLite DDL or SwiftData's internal layout. Fields are required unless marked nullable.

| Table | Field | Type and meaning |
| --- | --- | --- |
| Both | `runId` | App-generated UUID; canonical lowercase UUID string in backups. Shared by the two streams; no separate parent table. |
| Both | `sequence` | Nonnegative integer. Assigned in ingestion order, shared across both tables, contiguous from zero within the run. Never sort replay by wall time. |
| GPS observations | `capturedAtUnixUs` | UTC Unix microseconds, integer; original fix timestamp. |
| GPS observations | `receivedAtUnixUs` | UTC Unix microseconds, integer; wall-clock time of the callback. Preserve it separately so replay can apply fix freshness without treating capture time as arrival time. |
| GPS observations | `receivedElapsedUs` | Nonnegative integer microseconds on the monotonic run clock at callback delivery, including time paused. |
| GPS observations | `latitudeDeg`, `longitudeDeg` | Finite binary64 decimal degrees, ranges −90…90 and −180…180. |
| GPS observations | `horizontalAccuracyM` | Nullable finite binary64 meters. Null means unavailable, never zero; normalize platform invalid/unavailable accuracy sentinels to null without treating the observation as accepted. |
| GPS observations | `altitudeM`, `verticalAccuracyM`, `speedMps`, `speedAccuracyMps`, `courseDeg`, `courseAccuracyDeg` | Optional nullable finite binary64 source values, when provided and meaningful. Altitude can be negative, accuracy and speed values are nonnegative, course is in [0, 360), and course accuracy is in [0, 180]. Do not estimate missing values. |
| Run events | `atUnixUs` | UTC Unix microseconds, integer; wall-clock timestamp for the event, including display and ordering in History. |
| Run events | `elapsedUs` | Nonnegative integer microseconds on the monotonic run clock, including time paused. Start is zero. |
| Run events | `kind`, `payload` | Tagged event and its typed input, defined below. No generic metadata bucket. |

**Event payloads**

| Kind | Payload |
| --- | --- |
| `start` | `target`: nullable target. Null means a run with no target, not a fallback to app settings. |
| `targetChanged` | `target`: non-null target. Effective from the event forward. |
| `pause`, `resume`, `finish` | Empty object. |
| `locationAccessChanged` | `access`: `precise` or `unavailable`. Start assumes precise access under the existing start guard. |

A target stores its exact user-selected integer `amount`, `direction` (`pace` or `speed`), `distanceUnit` (`feet`, `meters`, `yards`, `miles`, `kilometers`), and `timeUnit` (`seconds`, `minutes`, `hours`). For pace, the amount is always **whole seconds per distance unit**; the time unit is the original presentation choice. For speed, it is **whole distance units per time unit**. Do not store a converted target alongside it. Event kinds describe the format; they do not implement mid-run edits, pauses or Current Pace in this change.

**Keys, ordering and validity.** Enforce uniqueness of `(runId, sequence)` per table and enforce cross-table uniqueness and contiguity at the repository boundary. Index those keys for replay and index `(kind, atUnixUs, runId)` for newest-first History with a stable tie-break. Start at sequence zero, require exactly one final Finish and a nondecreasing monotonic offset across the merged stream. Timestamp ties, multiple fixes per callback and backward wall-clock adjustments do not reorder replay. GPS captured outside the run is excluded at ingestion; replay must be fed the same normalized inputs and clock units as live measurement. Empty observation streams are valid. A pause must precede its resume, and a run may finish while paused. A no-target run has no target-change events in v1. Verify save, deletion and import atomically across both tables.

## Portable backup v1

See [JSON Schema](backup/run-history-v1.schema.json) and [example backups](backup/fixtures/). A UTF-8 JSON object holds `format: "pacerr-run-history"`, `version: 1`, and a `runs` array. Each entry groups the two arrays under one run UUID for transport only; it is **not** an extra database table. Array entries omit the enclosing run ID. Backup units and event payloads match the tables. Do not store settings, route segments, totals, or algorithm versions.

The schema checks shape, limits and field values. Import also checks the cross-stream invariants above and unique run IDs within the file; each array is in sequence order, and merging by sequence produces one valid run. Compare normalized inputs when checking identical IDs (treat a missing optional GPS field the same as null). Reject conflicts without overwriting, and reject an invalid file before writing anything. Enforce a 256 MiB UTF-8 file limit before parsing as well as the schema's 50,000-run, 2,000,000-observation-per-run, and 100,000-event-per-run caps. Export must not truncate silently or emit an archive the v1 importer cannot accept. All JSON integer fields stay within the exact integer range of interoperable binary64 JSON consumers.

## Risks / Trade-offs

- A new measurement policy can change old numbers and ghost pacing. That is intentional; test replay across versions and keep original inputs intact.
- Raw in-run observations are sensitive and long runs can be large. Minimize recorded fields, enforce bounds for imported data, and measure replay latency without introducing persisted derived data.
- Other proposals must not assume a stored progress stream or frozen historical totals. Future exports or shares are snapshots at the time the runner makes them.
