## Purpose

Let the runner choose whether the one prominent live pace gap is expressed in distance or equivalent time.

## ADDED Requirements

### Requirement: Choose distance or time without crowding the run screen

Pacerr SHALL offer a Pace Gap Distance or Time preference in the existing Settings, default to Distance, and display one prominent live gap in the selected format. A choice made during a run SHALL take effect immediately and persist without changing the run or its underlying gap.

#### Scenario: Switch formats during a run

- **WHEN** a runner changes the gap format from Distance to Time during an active run with valid feedback
- **THEN** the same gap appears as a time value rather than distance without restarting the timer, redoing earlier progress, or changing the target
- **AND** switching back displays distance in the previously selected distance unit

#### Scenario: Reopen with a saved gap format

- **WHEN** a runner relaunches Pacerr after choosing Time
- **THEN** the preference remains selected and applies to the next eligible run

### Requirement: Express the existing live gap as time at the target

For a simple pace target run, Pacerr SHALL compute the time equivalent by dividing the valid signed distance gap by the current target speed. It SHALL preserve the meaning of Ahead and Behind, distinguish the value from a finish projection, and show no number while live feedback is unavailable. It SHALL NOT change measurement or cue thresholds.

#### Scenario: Display the time equivalent of a positive or negative gap

- **WHEN** the valid gap is 30 feet ahead or behind at a target of 8:00 per mile
- **THEN** Time shows approximately three seconds ahead or behind respectively
- **AND** the calculation is the same in metric display units

#### Scenario: Change target during a time-gap run

- **WHEN** a runner commits a mid-run target change with Time selected
- **THEN** the time value uses the new speed while the measured and expected progress accrued before the edit are preserved

#### Scenario: Live feedback is temporarily unavailable

- **WHEN** live pace is awaiting measurements or the current reading becomes stale
- **THEN** Pacerr shows its regular unavailable state without an old time value
