## ADDED Requirements

### Requirement: Adjust the target during an active run
The active-run screen SHALL offer a direct, accessible way to choose a new valid target in the current rate format and units without opening Settings. A confirmed change SHALL apply immediately and leave the current run and next-run preset intact. Cancelling or dismissing an edit SHALL leave the active target unchanged.

#### Scenario: Pick a slower target on the run screen
- **WHEN** the runner opens the target control on the active-run screen and applies a valid slower target
- **THEN** the displayed active target changes without requiring Settings
- **AND** elapsed time, recorded distance, GPS tracking, and the identity of the run continue without resetting

#### Scenario: Cancel an unconfirmed change
- **WHEN** the runner previews a different target and cancels or dismisses the editor
- **THEN** the active target and its comparison remain unchanged and the run continues

#### Scenario: Edit pace or speed within the supported range
- **WHEN** the runner edits the target in time-per-distance or distance-per-time format
- **THEN** only valid targets in the selected format and units can be applied
- **AND** faster and slower adjustments correspond to the physical rate in either format

#### Scenario: Start another run after adjusting the active target
- **WHEN** a runner adjusts the target mid-run, ends the run, and returns to setup
- **THEN** the prior next-run preset is unchanged

### Requirement: Show the targets used in a completed run
For a run with target changes, the completed summary SHALL distinguish the starting target and each subsequent confirmed target, with its elapsed change time. It SHALL retain measured distance, elapsed time, and average pace. Any comparison to the starting target alone SHALL be labeled separately from the changing target plan.

#### Scenario: Review a run with multiple target changes
- **WHEN** the runner reviews a completed run with multiple confirmed changes and switches display units
- **THEN** the same targets appear in order at their original change times, formatted in the selected units
- **AND** the measured run statistics do not change

#### Scenario: Review a run with no target changes
- **WHEN** the runner ends without applying a new target
- **THEN** results show the single existing target and no change history

## MODIFIED Requirements

### Requirement: Show continuous pace gap
The app SHALL compare measured progress with the distance implied by the target pace and time since the first fix of the first accepted in-run segment. It SHALL use sample timestamps to measure segment duration, apply the same eligibility rules in foreground and background, and smooth the displayed gap.

#### Scenario: Runner is ahead
- **WHEN** the smoothed measured distance is greater than the cumulative expected distance under the target schedule
- **THEN** the displayed pace gap is a positive number in the selected gap unit

#### Scenario: Runner is behind
- **WHEN** the smoothed measured distance is less than the cumulative expected distance under the target schedule
- **THEN** the displayed pace gap is a negative number in the selected gap unit

#### Scenario: First pace reading after GPS acquisition
- **WHEN** GPS takes time to acquire and the first accepted in-run distance segment is covered at exactly the target pace
- **THEN** the first pace gap is zero
- **AND** the visible elapsed timer includes the time since Start Run

#### Scenario: Delayed delivery of an eligible second fix
- **WHEN** the initial fix is captured at second 1 and the second fix is captured at second 9 and delivered at second 15, and both incoming fixes and their segment meet the quality rules
- **THEN** the first pace reading uses the eight-second segment regardless of whether a timer expired readiness between the two callbacks

#### Scenario: Initial fix cannot form a valid segment
- **WHEN** the interval between an initial fix and the next eligible fix exceeds the accepted segment interval
- **THEN** pace feedback stays unavailable until a segment is accepted
- **AND** the pace clock begins at the first fix of that accepted segment

#### Scenario: GPS is interrupted after pace tracking starts
- **WHEN** GPS becomes unavailable after the first accepted distance segment and subsequently recovers
- **THEN** the pace comparison continues from its original pace start once reliable feedback resumes

#### Scenario: Apply a target without rewriting earlier progress
- **WHEN** the runner applies a new target after pace comparison has begun
- **THEN** expected distance accrued before confirmation is preserved, with no jump or reset to the live gap due to the edit
- **AND** expected distance from confirmation onward accrues at the new target

#### Scenario: Compare against two successive targets
- **WHEN** the comparison clock has accrued one minute at 10:00 per mile and then one minute at a new 12:00 per mile target
- **THEN** the expected distance is 0.1 mile plus one twelfth of a mile, not two minutes at 12:00 per mile

#### Scenario: Change the target across a GPS interruption
- **WHEN** the runner confirms a target while feedback is waiting for its first usable segment or is temporarily unavailable
- **THEN** the active target updates while pace feedback stays unavailable until a usable segment
- **AND** resumed comparison uses the target schedule over the existing comparison window without inventing movement or applying the new rate to earlier time
