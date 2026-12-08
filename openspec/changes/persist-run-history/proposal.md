## Why

Pacerr currently loses completed results when the runner leaves the results screen. Runners should be able to revisit runs offline, and improvements to the measurement algorithm should apply to past runs without silently freezing old calculation errors.

## What Changes

- Persist exactly two logical tables keyed by run UUID: GPS observations before filtering, and timestamped run events (including Start, Finish, and supported target changes). No separate run record.
- Use the same deterministic measurement engine for live input and replay. Calculate route, distance, average pace, splits, and progress from the saved inputs using the current rules, rather than persisting calculated results.
- Add Run History so the runner can reopen or delete a run. Preserve runs with no usable GPS data.
- Offer explicit offline backup and restore with a versioned, Android-compatible format that preserves inputs, not database internals or calculated statistics.

## Capabilities

### New Capabilities

- `run-history`: Offline storage, replay, retrieval, and portable backup/restore of recorded runs.

### Modified Capabilities

None. Extract the existing measurement policy without changing its behavior as part of this proposal.

## Impact

Affects the run-finalization flow, measurement implementation, local persistence, and History navigation. Precise location stays in private local storage unless explicitly exported. No account, automatic transfer, or telemetry. GPX, iCloud, Health, and unfinished-run recovery remain separate.
