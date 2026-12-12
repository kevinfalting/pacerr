## Purpose

Let a runner rehearse an ordered distance-based pace plan while keeping the ordinary Pacerr run available.

## ADDED Requirements

### Requirement: Set an optional distance-based pace plan

Pacerr SHALL let a runner choose an optional ordered plan with positive distances and supported target rates before starting. It SHALL preview the order, targets, and total distance. Choosing or dismissing the editor SHALL NOT start a run, and the normal fixed-target setup SHALL remain available.

#### Scenario: Confirm a progression plan

- **WHEN** the runner enters one mile at 10:00 per mile followed by one mile at 8:00 per mile and confirms
- **THEN** setup shows both ordered targets and a two-mile total before Start Run

#### Scenario: Decline or enter an invalid plan

- **WHEN** a runner dismisses the editor or attempts to apply a zero-distance or unsupported-rate segment
- **THEN** Pacerr does not start a run or replace the existing valid setup with an invalid plan

### Requirement: Follow measured segments against one pace plan

Pacerr SHALL advance the current segment at measured cumulative distance boundaries. Its gap SHALL compare measured distance to the plan's cumulative distance at the same elapsed comparison time, using the existing pace comparison origin. A boundary SHALL NOT reset the elapsed timer or the gap. Unavailable measurements SHALL NOT be invented.

#### Scenario: Compare to the plan at minute fourteen

- **WHEN** a runner has measured 1.6 miles at comparison minute 14 of a 10:00 then 8:00 per mile two-mile plan
- **THEN** the second target is active, plan distance is 1.5 miles, and the gap is 0.1 mile ahead

#### Scenario: Enter a segment early or late

- **WHEN** measured progress reaches a boundary before or after its planned time
- **THEN** the new target applies to the current segment without rewriting the prior comparison or resetting elapsed time

#### Scenario: Lose or regain usable GPS

- **WHEN** GPS feedback is unavailable
- **THEN** Pacerr withholds the live gap and does not claim a new boundary from a guessed distance
- **AND** once feedback is usable, segment selection uses the latest measured distance without replaying missed transitions or manufacturing boundary times

### Requirement: Finish the run independently of the plan

Pacerr SHALL distinguish completing the planned distance from ending the active run. The reference SHALL NOT extend past the planned total. The runner SHALL retain the ability to deliberately end the run at any time.

#### Scenario: Reach the planned distance

- **WHEN** measured distance reaches the final boundary
- **THEN** Pacerr marks the plan complete without ending the run or inventing another segment

#### Scenario: Take longer than the planned time

- **WHEN** comparison time exceeds the plan duration before the runner reaches its total distance
- **THEN** the reference remains at the planned total and the run continues with its current segment target
