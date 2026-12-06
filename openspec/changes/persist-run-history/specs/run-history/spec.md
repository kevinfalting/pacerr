## Purpose

Keep finished Pacerr runs and their recorded routes private, durable, available offline, and portable through explicit backup and restore.

## ADDED Requirements

### Requirement: Save each completed run locally

The app SHALL save each ended run and its recorded route together, locally and without a network or account. It SHALL preserve an app-generated run identity across retries and relaunches. The record SHALL retain start and end timestamps, original target, elapsed time, distance, and average pace or its unavailability.

#### Scenario: Finish a run offline

- **WHEN** a runner ends a run while the phone is offline
- **THEN** the completed run is saved locally with its original summary and any recorded route
- **AND** it remains available after dismissing results and relaunching the app

#### Scenario: Finish without a usable distance segment

- **WHEN** a runner ends a run before an in-run distance segment is accepted
- **THEN** history saves the actual elapsed time, zero distance, and an unavailable average pace with the original target

#### Scenario: Recover from a failed save

- **WHEN** the app cannot commit the run at finish
- **THEN** it reports that the run has not yet been saved and offers a retry using the pending snapshot
- **AND** a successful retry leaves exactly one complete record with the original identity and never a partial summary or orphaned route

### Requirement: Retain the measured active-run GPS route

For a completed run the app SHALL retain the ordered, accepted active-run route fixes as latitude, longitude, sample time, and horizontal accuracy, with continuity boundaries where measurement reestablished a baseline. It SHALL NOT retain preparation or rejected fixes in history or insert points in a gap. Saving history SHALL NOT change live measurement or pace calculations.

#### Scenario: Preparation or late callbacks occur around a run

- **WHEN** preparation fixes arrive before or after a run, or a queued fix outside that run's time bounds arrives during it
- **THEN** the saved route excludes those fixes

#### Scenario: Tracking continues with the screen locked

- **WHEN** an authorized active run accepts fixes while the iPhone is locked
- **THEN** those fixes are retained in the completed route in sample order under the same policy as foreground fixes

#### Scenario: A GPS gap forces a new baseline

- **WHEN** the tracker accepts a new baseline after a gap that cannot be measured as a segment
- **THEN** the stored route marks a break instead of connecting the two sides as measured movement

### Requirement: Revisit completed runs

The app SHALL provide a Run History entry point on setup, show newest completed runs first, and present a clear empty state before any runs have been saved. It SHALL let the runner reopen the completed results for a saved run with the original recorded values and today's display preferences without editing the run.

#### Scenario: Change the target or display units after a run

- **WHEN** a runner changes the next-run target or display units and reopens a saved result
- **THEN** it still shows the saved run's original target and statistics in the current display units
- **AND** a previously unavailable average remains unavailable

### Requirement: Keep saved history private and allow deletion

Pacerr SHALL keep history and route coordinates in private app storage. Pacerr SHALL NOT automatically upload coordinates or include them in diagnostics. A runner SHALL be able to confirm or cancel deletion of an individual saved run. Confirmed deletion SHALL remove the summary and associated route from the local history together.

#### Scenario: Confirm deletion

- **WHEN** the runner confirms deletion of a saved run
- **THEN** the summary and its route are no longer retrievable from the app, including after relaunch
- **AND** other runs are unchanged

#### Scenario: Cancel deletion

- **WHEN** the runner cancels the confirmation
- **THEN** both the run and its route remain available

### Requirement: Preserve measured progress independently of the route

Pacerr SHALL preserve an ordered elapsed-time and cumulative measured-distance timeline for completed runs with usable measurements, including coverage boundaries. It SHALL NOT fabricate progress across missing measurements or substitute geometry-derived distance for the originally recorded values.

#### Scenario: Read progress without loading coordinates

- **WHEN** a completed run with recorded measurements is reopened or exported
- **THEN** its elapsed-distance timeline and coverage boundaries are available independently of the route
- **AND** no missing interval is presented as measured

### Requirement: Back up and restore history with a portable file

Pacerr SHALL offer explicit offline export and import using a documented, versioned format independent of local database and platform. It SHALL preserve stable IDs, original targets and available target changes, timing, statistics, measured progress, and optional accepted GPS samples. It SHALL disclose sensitive contents before export.

#### Scenario: Restore on another supported Pacerr platform

- **WHEN** a runner opens a valid supported Pacerr backup on another device, including Android once available, and explicitly confirms import
- **THEN** restored runs retain their original identities, statistics, targets, progress and recorded routes without requiring iCloud or any other account
- **AND** restoring does not itself send the runs to a server or Apple Health

#### Scenario: Re-import or encounter a different record with the same identity

- **WHEN** an import includes a run whose stable identity is already in local history
- **THEN** an identical run is not duplicated, and a conflicting record is reported without overwriting the saved run

#### Scenario: Open an invalid or unsupported backup

- **WHEN** a backup is malformed, exceeds documented safety bounds, or uses an unsupported format version
- **THEN** Pacerr explains why the backup cannot be imported and leaves existing history unchanged
