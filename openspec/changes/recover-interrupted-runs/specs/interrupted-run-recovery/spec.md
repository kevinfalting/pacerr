## Purpose

Preserve recorded run progress and let a runner explicitly continue an interrupted or intentionally suspended run from History.

## ADDED Requirements

### Requirement: Preserve unfinished runs in private History

Pacerr SHALL checkpoint active runs locally under a stable run ID with their last coherent recorded time, target and target changes, measured totals, and accepted route. After an unexpected termination, it SHALL surface recoverable data in History as Interrupted. Save for Later SHALL persist a labeled resumable run before reporting success. Neither path SHALL restart tracking automatically.

#### Scenario: The battery dies or the app is quit

- **WHEN** the recording session has terminated and Pacerr relaunches with a recoverable checkpoint
- **THEN** History shows one Interrupted run with the last recorded progress and a Resume option
- **AND** it does not count unverified time, movement, or measurements

#### Scenario: Save a run for later intentionally

- **WHEN** the runner uses Save for Later instead of End Run
- **THEN** recording stops and the same run appears in History as Saved for Later

#### Scenario: Ordinary lock does not interrupt an active run

- **WHEN** the runner returns and the original recording is still active
- **THEN** Pacerr returns to the active run without showing a recovery entry or starting a duplicate session

### Requirement: Resume the same run without inventing progress

When the runner selects Resume on an eligible History entry, Pacerr SHALL continue the same run ID with its measured totals, recorded active time, target progress, and last effective target. It SHALL begin a new segment with fresh measurement baselines, exclude unrecorded time and movement, and keep location-dependent metrics unavailable until the new data supports them.

#### Scenario: Resume after time away or after changing location

- **WHEN** a runner resumes a stopped run later or at a different location
- **THEN** measured and expected progress continue from the last recorded values
- **AND** the route shows a break and no time or distance is added for the gap

#### Scenario: Resume before GPS is ready

- **WHEN** no usable position segment exists after Resume
- **THEN** active timing continues but no live GPS-dependent value or synthetic route is presented

#### Scenario: Another run is already active

- **WHEN** the runner requests Resume while a different run is recording
- **THEN** Pacerr leaves the active run intact and asks them to finish it or save it for later first

### Requirement: Finish or discard without duplicating history

Pacerr SHALL offer Finish as Partial and confirmed Discard for an unfinished run. End Run SHALL finalize the run without a Resume action. Pacerr SHALL reconcile writes by run ID without duplicating progress or records. Unfinished runs SHALL NOT be automatically exported to external services.

#### Scenario: Continue and then end the run

- **WHEN** a runner resumes a saved run and later uses End Run
- **THEN** History shows one finalized run with the recorded segments and time, labeled as segmented
- **AND** the finalized run is not resumable

#### Scenario: Recording ends just after finalization

- **WHEN** a stale checkpoint remains for a committed final run on relaunch
- **THEN** History retains the final run and does not offer Resume for the stale checkpoint

#### Scenario: A save or resume fails

- **WHEN** local storage cannot commit a save or resumed session
- **THEN** Pacerr reports the failure without creating a duplicate or losing the prior recoverable state
