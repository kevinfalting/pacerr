## Purpose

Preserve the portion of a Pacerr run that was actually recorded when its session ends unexpectedly.

## ADDED Requirements

### Requirement: Keep a durable interrupted-run checkpoint

Pacerr SHALL checkpoint active runs in private storage with a stable run identity and a coherent snapshot of the last recorded elapsed time, target, measured stats, and any accepted route segments. A checkpoint SHALL NOT appear in history or be shared to another device or service before the runner chooses what to do with it.

#### Scenario: Recording ends before the next checkpoint

- **WHEN** a session terminates unexpectedly before it can persist its newest measurements
- **THEN** recovery uses only the last coherent checkpoint and does not add unverified time, distance, or route points

#### Scenario: The recording is still active

- **WHEN** the runner returns after ordinary backgrounding or locking and the original run is active
- **THEN** Pacerr returns to the same active run rather than showing a recovery prompt or starting another session

### Requirement: Let the runner keep or discard a partial run

When recovery finds an ended session with a valid unconsumed checkpoint, Pacerr SHALL offer to save it to local history as a labeled partial run or discard it. Recovery SHALL NOT restart tracking or bridge missing measurements. A saved partial SHALL NOT be automatically exported as a completed workout.

#### Scenario: Save a recoverable partial run

- **WHEN** the runner chooses Save Partial Run
- **THEN** history preserves the measured values, available route segments, and target in one labeled partial record
- **AND** downtime and missing GPS measurements are not presented as recorded progress

#### Scenario: Recover with insufficient GPS measurements

- **WHEN** the checkpoint has recorded elapsed time but no usable distance segment
- **THEN** the partial shows recorded timing with average pace unavailable and does not synthesize a route

#### Scenario: Discard a checkpoint

- **WHEN** the runner confirms Discard
- **THEN** Pacerr removes the recovery entry and does not create a history record

### Requirement: Resolve recovery without duplicate records

Pacerr SHALL reconcile checkpoints against existing history by run identity. A successful save or discard SHALL resolve the checkpoint. A failed save SHALL leave a retryable recovery entry without exposing a partial write or creating a duplicate history record.

#### Scenario: Pacerr stops just after finalizing a run

- **WHEN** the app relaunches with both a checkpoint and a committed history record for the same run
- **THEN** it retains that one record and clears the stale recovery entry without offering a second save

#### Scenario: Saving the partial fails

- **WHEN** local storage rejects a recovery save
- **THEN** Pacerr reports the failure, leaves the checkpoint recoverable, and does not claim it saved a run
