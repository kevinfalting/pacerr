## Context

Pacerr can use the same completed-run record for viewing its results and preparing a portable route. Standard GPX has time-stamped track points and separate track segments; it is not a full-fidelity backup of Pacerr's workout metrics or preferences.

## Goals / Non-Goals

- Create one valid GPX 1.1 activity track on demand from one completed run.
- Preserve recorded points, chronology, and segment breaks without requiring connectivity or an account.
- Give the runner control of where the file goes.
- Do not connect to third-party APIs, add Apple Health integration, or export from active runs.

## Decisions

- **Results action.** A runner can initiate Export GPX from the same results view whether just finished or opened via Run History. Make the precise locations and timestamps disclosure visible before handoff. If the run lacks an exportable route, explain why without showing a share sheet.
- **Track, not route instructions.** Encode GPX 1.1 XML using an activity track (`trk`) with ordered segments (`trkseg`), latitude/longitude points, and original sample times in UTC. An exportable route has at least one recorded distance segment; never synthesize a point to make a timer-only workout importable or interpolate across a break.
- **Keep handoff local.** Write a temporary export file and present the system share sheet, including Save to Files. Pacerr does not transmit the file automatically. Temporary files should be private and eligible for cleanup after handoff or cancellation, not part of run history. A failure should be visible and retryable from results.
- **Keep the promise specific.** Recipients may calculate elapsed time, distance, and pace differently. Pacerr exports recorded GPS samples rather than expecting other apps to reproduce its summary. GPX contains exact locations: a user-selected destination may store or share the file according to its own settings.

## Validation

- Parse a synthetic fixture against the published [GPX 1.1 schema](https://www.topografix.com/GPX/1/1/), including multiple segments, timestamps, and no extra points across a gap.
- Test immediate results and history results, offline Save to Files, timer-only runs, cancellation, and retry.
- Manually verify an import of a synthetic activity in a target that advertises GPX support (for example, [Strava’s activity file uploader](https://support.strava.com/en-us/articles/15402066-how-do-i-get-my-activities-to-strava)). Use an authorized account only and do not use a personal route as the test fixture.
