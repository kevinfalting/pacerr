# run-pace-feedback Specification

## Purpose

Helps runners maintain a chosen pace during a continuous run by showing their distance gap from the pace target in a simple, glanceable format. The first release supports phone-based runs on iPhone.

## Requirements

### Requirement: Set a target pace
The app SHALL let a runner set a target pace before starting a run.

#### Scenario: Configure target pace
- **WHEN** a runner enters a valid target pace
- **THEN** the app makes that pace the goal for the next run

### Requirement: Track a continuous run
The app SHALL use the iPhone to track elapsed run time and distance during an active run without requiring an Apple Watch.

#### Scenario: Start a phone-based run
- **WHEN** a runner starts a run on the iPhone
- **THEN** the app begins tracking elapsed time and distance using the phone

### Requirement: Show continuous pace gap
The app SHALL continuously compare measured run progress with the distance implied by the target pace and elapsed time, smoothing the displayed gap to reduce GPS fluctuation.

#### Scenario: Runner is ahead
- **WHEN** the smoothed measured distance is greater than the distance implied by the target pace
- **THEN** the displayed pace gap is a positive number of feet

#### Scenario: Runner is behind
- **WHEN** the smoothed measured distance is less than the distance implied by the target pace
- **THEN** the displayed pace gap is a negative number of feet

### Requirement: Make pace gap glanceable
During a run, the primary display SHALL show one large signed number in feet, with a green background for a positive gap and a red background for a negative gap.

#### Scenario: Display positive gap
- **WHEN** the displayed pace gap is positive
- **THEN** the app shows the positive feet value and a green background

#### Scenario: Display negative gap
- **WHEN** the displayed pace gap is negative
- **THEN** the app shows the negative feet value and a red background

#### Scenario: Display on target
- **WHEN** the displayed pace gap is zero
- **THEN** the app shows zero feet on a green background

### Requirement: Support continuous runs without pause handling
The MVP SHALL treat an active run as continuous and SHALL NOT provide pause or resume behavior.

#### Scenario: Runner completes a continuous run
- **WHEN** the runner ends the active run
- **THEN** the app stops run tracking and does not offer pause or resume controls

### Requirement: Show post-run statistics
After a run ends, the app SHALL show a run summary with distance, elapsed time, average pace, and target pace, and SHALL let the runner exit the run view to return to the app's main view.

#### Scenario: Review completed run
- **WHEN** the runner ends a run
- **THEN** the app presents the run summary with distance, elapsed time, average pace, and target pace

#### Scenario: Exit completed run view
- **WHEN** the runner exits the completed run view
- **THEN** the app returns to its main view
