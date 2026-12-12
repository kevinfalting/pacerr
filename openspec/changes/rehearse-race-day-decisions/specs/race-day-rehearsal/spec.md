## Purpose

Help runners practice a race's pacing decisions on their own route without pretending to reproduce the race's terrain.

## ADDED Requirements

### Requirement: Prepare an optional race rehearsal

Pacerr SHALL support optional notes attached to ordered checkpoints within a distance-based pace plan. It SHALL preview note distances and targets before Start. A rehearsal SHALL NOT be required for ordinary pacing, and planned notes SHALL NOT be presented as terrain measured along the practice route.

#### Scenario: Prepare a race plan for a different route

- **WHEN** a runner attaches a note about a race-day climb to a checkpoint and reviews the plan
- **THEN** the app identifies it as a planned decision and does not require the runner to be near that course

### Requirement: Deliver notes at measured progress checkpoints

Pacerr SHALL use accepted cumulative distance to determine which checkpoint note applies. A note SHALL NOT change the pacing plan or end the run. The app SHALL NOT infer a crossing from unavailable data or replay a burst of missed notes. A loaded Watch rehearsal SHALL work without a connected phone.

#### Scenario: Pass the same checkpoint on two practice routes

- **WHEN** comparable measured distance reaches the same planned checkpoint on either route
- **THEN** Pacerr presents the same rehearsal note regardless of the practice route's coordinates or grade

#### Scenario: Recover measurements beyond several checkpoints

- **WHEN** valid progress resumes beyond several checkpoint distances
- **THEN** Pacerr does not invent the missing checkpoint times or play the earlier notes in succession

### Requirement: Review actual execution against the plan

After a rehearsal, Pacerr SHALL distinguish planned checkpoint timing from measured checkpoint timing and SHALL label unavailable or unreached checkpoint results. It SHALL NOT claim that practice reproduced course conditions.

#### Scenario: Review an incomplete rehearsal

- **WHEN** the runner ends a rehearsal before all checkpoints are measured
- **THEN** the review shows comparable checkpoint results and does not fill missing entries with goal times
