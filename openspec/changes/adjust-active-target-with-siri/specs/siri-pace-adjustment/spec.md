## Purpose

Let runners make a deliberate, predictable target adjustment by voice without interrupting an active run.

## ADDED Requirements

### Requirement: Configure the pace adjustment step
Pacerr SHALL persist a Pace Adjustment Step in its existing Settings, accessible during a run. It SHALL offer 5, 15, and 30 seconds per mile or their physical equivalents, default to 15 seconds per mile, and apply settings changes to subsequent relative adjustments. Siri and any in-app Faster/Slower controls SHALL use the same step.

#### Scenario: Change the step during a run
- **WHEN** the runner changes the step while a run is active but does not issue an adjustment
- **THEN** the setting is saved without changing the active target, timer, distance, or pace gap
- **AND** the next Faster or Slower action uses the new step

#### Scenario: Reformat the adjustment step
- **WHEN** the runner changes between miles and kilometers or between pace and speed formats
- **THEN** the saved step still represents the same physical change in time per distance

### Requirement: Apply one relative Siri target edit
Pacerr SHALL expose named Faster and Slower Siri actions for an active run. Each successful action SHALL adjust the effective target by one configured step, preserve accrued comparison and recorded progress, and confirm the committed target in the current rate format and units. It SHALL NOT change the next-run preset.

#### Scenario: Slow a nine-minute target by thirty seconds
- **WHEN** an active run has a target of 9:00 per mile, a step of 30 seconds per mile, and the runner says the registered Slower phrase
- **THEN** the target becomes 9:30 per mile and the spoken response confirms it

#### Scenario: Speed a nine-minute target by thirty seconds
- **WHEN** an active run has a target of 9:00 per mile, a step of 30 seconds per mile, and the runner says the registered Faster phrase
- **THEN** the target becomes 8:30 per mile and the spoken response confirms it

#### Scenario: Adjust with no usable GPS feedback
- **WHEN** an active run lacks a usable pace reading but Siri can reach the active run safely
- **THEN** the valid change still applies from that moment onward, without fabricating a pace reading or changing earlier expected distance

#### Scenario: The displayed speed rounds to the same number
- **WHEN** a valid change would leave the rounded speed label unchanged
- **THEN** Siri confirms the new target with a time-per-distance equivalent that makes the change audible without altering the stored rate

### Requirement: Reject voice edits that cannot be applied safely
Pacerr SHALL NOT start, end, or replace a run through the action. It SHALL leave the target unchanged when an active run cannot be reached, the run changes before commit, or the proposed rate is invalid. It SHALL NOT report a successful edit or queue a deferred edit in these cases.

#### Scenario: No matching active run
- **WHEN** the runner invokes an action with no active run, or the original run ends before the edit can commit
- **THEN** no target changes and no run starts
- **AND** the runner is told the edit could not be applied

#### Scenario: A step exceeds a supported target rate
- **WHEN** the next adjustment would fall outside the supported pacing range
- **THEN** Siri explains that the adjustment would exceed the limit and the current target is unchanged

#### Scenario: Siri cannot make the edit on a locked phone
- **WHEN** platform policy or process state prevents the action from reaching the active run while locked
- **THEN** Pacerr leaves the run unchanged and does not replay the edit later
- **AND** where a response is available it directs the runner to the in-app target control
