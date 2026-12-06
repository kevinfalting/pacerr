## Purpose

Let the runner display the live pace gap as distance, equivalent time, or both.

## ADDED Requirements

### Requirement: Choose distance, time, or both on the live run screen

Pacerr SHALL offer Distance, Time, or Both in Settings and default to Distance only. Both SHALL support distance primary, time primary, or equal prominence, with distinct units and one shared pace status. A choice made during a run SHALL take effect immediately and persist without changing the run or its underlying gap.

#### Scenario: Switch formats during a run

- **WHEN** a runner changes the gap format from Distance to Time during an active run with valid feedback
- **THEN** the same gap appears as a time value rather than distance without restarting the timer, redoing earlier progress, or changing the target
- **AND** switching back displays distance in the previously selected distance unit

#### Scenario: Show both forms of the same gap

- **WHEN** a runner chooses Both and selects a layout
- **THEN** the same live gap is shown in labeled distance and time units, ordered and emphasized according to the chosen layout
- **AND** the secondary value remains legible and no duplicate pace-status label is required

#### Scenario: Reopen with a saved gap format

- **WHEN** a runner relaunches Pacerr after choosing Time or Both
- **THEN** the format and any Both prominence choice remain selected and applies to the next eligible run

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
