## ADDED Requirements

### Requirement: Communicate live pace availability during a run
The app SHALL visibly and accessibly distinguish first acquisition, interrupted pace, and blocked location access. The app SHALL hide stale pace without waiting for a callback. Elapsed time SHALL continue, and accrued distance and End Run SHALL be preserved. A fresh fix alone SHALL NOT restore live pace; a newly accepted in-run segment is required.

#### Scenario: Ready before starting but still measuring
- **WHEN** a runner starts after seeing GPS ready in setup and receives a fresh in-run fix without an accepted segment
- **THEN** the active run indicates that it is waiting for its first pace reading and shows no live pace gap

#### Scenario: Live feedback goes stale without a callback
- **WHEN** the last usable fix expires after live pace has been displayed and precise access remains enabled
- **THEN** the live pace gap is replaced by a temporary interruption message without waiting for a new location callback
- **AND** elapsed time advances, accrued distance is retained, and End Run remains available

#### Scenario: GPS reacquires a fix before recovering pace
- **WHEN** a fresh fix arrives after an interruption but no new segment has yet been accepted
- **THEN** GPS readiness may return while live pace remains visibly unavailable
- **AND** live pace returns only once a new accepted segment supplies a current reading using the original pace comparison start

#### Scenario: Return to the run with expired pace
- **WHEN** the runner reopens the same active run after locking or backgrounding the iPhone and the last pace reading is now stale
- **THEN** the app shows current pace availability instead of briefly redisplaying the old live gap

#### Scenario: A permission limitation supersedes a signal interruption
- **WHEN** pace is interrupted and precise location access becomes unavailable
- **THEN** the app shows the appropriate location recovery guidance instead of continuing to describe the interruption as a temporary signal problem
