## MODIFIED Requirements

### Requirement: Set a target pace
The app SHALL let a runner set a target before starting a run using scroll wheels without typing. In Settings, the runner SHALL be able to select time per distance or distance per time, using feet, meters, yards, miles, or kilometers and seconds, minutes, or hours. The wheels SHALL offer only positive whole values equivalent to 0.5 through 30 miles per hour. The app SHALL omit unit pairs with no such value. Speed SHALL use one wheel that displays whole numbers.

#### Scenario: Configure target pace
- **WHEN** a runner sets a valid target pace using the scroll wheels
- **THEN** the app makes that pace the goal for the next run

#### Scenario: Choose minutes and seconds with wheels
- **WHEN** a runner selects minutes per mile and scrolls to 8 minutes and 30 seconds
- **THEN** the app displays an 8:30 per mile target without opening a keyboard

#### Scenario: Choose distance and time for a speed target
- **WHEN** a runner selects yards and seconds in distance-per-time format and scrolls to a valid value
- **THEN** the app accepts the selected number of yards per second as the target for the next run

#### Scenario: Scroll to the lowest target
- **WHEN** a runner scrolls the wheels to the lowest target
- **THEN** the app offers the lowest whole value in the pacing range

#### Scenario: Scroll a whole-number speed
- **WHEN** a runner edits a speed in feet per hour
- **THEN** a single wheel displays the complete speed, including values with four or more digits

#### Scenario: Omit a unit pair beyond the pacing range
- **WHEN** a runner chooses miles for a speed target
- **THEN** the app offers hours as the time unit because even one mile per minute exceeds the highest target

### Requirement: Show continuous pace gap
The app SHALL continuously compare measured run progress with the distance implied by the target pace and elapsed time, smoothing the displayed gap to reduce GPS fluctuation.

#### Scenario: Runner is ahead
- **WHEN** the smoothed measured distance is greater than the distance implied by the target pace
- **THEN** the displayed pace gap is a positive number in the selected gap unit

#### Scenario: Runner is behind
- **WHEN** the smoothed measured distance is less than the distance implied by the target pace
- **THEN** the displayed pace gap is a negative number in the selected gap unit

### Requirement: Make pace gap glanceable
During a run, the primary display SHALL show one large signed number in the selected gap unit, with a green background for a positive gap and a red background for a negative gap.

#### Scenario: Display positive gap
- **WHEN** the displayed pace gap is positive
- **THEN** the app shows the positive value in the selected gap unit and a green background

#### Scenario: Display negative gap
- **WHEN** the displayed pace gap is negative
- **THEN** the app shows the negative value in the selected gap unit and a red background

#### Scenario: Display on target
- **WHEN** the displayed pace gap is zero
- **THEN** the app shows zero in the selected gap unit on a green background

### Requirement: Show post-run statistics
After a run ends, the app SHALL show a run summary with distance in the selected distance unit, elapsed time, average pace, and target pace, and SHALL let the runner exit the run view to return to the app's main view.

#### Scenario: Review completed run
- **WHEN** the runner ends a run
- **THEN** the app presents the run summary with distance in the selected distance unit, elapsed time, average pace, and target pace

#### Scenario: Exit completed run view
- **WHEN** the runner exits the completed run view
- **THEN** the app returns to its main view

### Requirement: Show target and average in the selected rate format
The app SHALL present the active target and the completed run’s target and average using the current rate format and units. A display change SHALL preserve the actual target and recorded average for that run. The app SHALL display live total distance using the selected distance unit.

#### Scenario: Review a run started with a speed target
- **WHEN** a runner starts a run with a target in kilometers per hour and ends it with enough data to calculate an average, without changing settings
- **THEN** the active target and the summary’s target and average are shown in kilometers per hour

#### Scenario: Reformat an active or completed run
- **WHEN** a runner changes from minutes per mile to minutes per kilometer during an active run or from the run summary
- **THEN** the applicable target and average labels use minutes per kilometer and refer to the same underlying rates as before

#### Scenario: Change units without an available average
- **WHEN** a runner changes the rate format for a summary with too little data to calculate an average
- **THEN** the average remains unavailable in the new format
