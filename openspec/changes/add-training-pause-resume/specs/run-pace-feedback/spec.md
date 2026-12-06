## MODIFIED Requirements

### Requirement: Support continuous runs without pause handling

The app SHALL start in Continuous mode by default and SHALL NOT offer Pause or Resume for a Continuous run. It SHALL allow the runner to opt in to Training mode with manual Pause and Resume before starting a run; that selection SHALL NOT change the default for the next run. Training SHALL apply only to simple-target runs until other pacing modes define paused timing.

#### Scenario: Runner completes a continuous run
- **WHEN** the runner ends an active Continuous run
- **THEN** the app stops run tracking and does not offer pause or resume controls

#### Scenario: Start without selecting Training
- **WHEN** a runner starts without selecting Training mode, including after a Training run
- **THEN** the run uses continuous timing and has no pause or resume controls

## ADDED Requirements

### Requirement: Pause and resume the same training run

A Training run SHALL offer explicit Pause and Resume. A pause SHALL freeze active time, measured distance, and expected progress and withhold live pace. Resume SHALL restart active timing in the same run without counting paused time or movement. Starting a fresh measurement baseline and usable segment SHALL be required to restore live pace.

#### Scenario: Move during a deliberate pause
- **WHEN** a runner pauses a Training run, moves, and resumes
- **THEN** active time resumes with the same target and prior progress
- **AND** the pause and the displacement across it do not change measured distance or expected progress

#### Scenario: Resume with no usable GPS
- **WHEN** a runner resumes Training before a usable post-resume segment is accepted
- **THEN** active time continues while live pace stays unavailable and delayed fixes from before resume are not measured

### Requirement: Finish a training run with unambiguous timing

The app SHALL allow a Training run to end while paused or active. Training results SHALL distinguish active time from total elapsed time and exclude paused intervals from measured distance and the average pace window. Continuous result timing SHALL remain unchanged.

#### Scenario: End a run without resuming
- **WHEN** a runner confirms End Run while Training is paused
- **THEN** the app finalizes the same run once and reports active time excluding pauses and total elapsed including them
- **AND** average pace remains unavailable if the run has no usable measured segment
