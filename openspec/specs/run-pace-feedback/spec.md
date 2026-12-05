# run-pace-feedback Specification

## Purpose

Helps runners maintain a chosen pace during a continuous run by showing their distance gap from the pace target in a simple, glanceable format. The first release supports phone-based runs on iPhone.

## Requirements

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

### Requirement: Track a continuous run
The app SHALL use the iPhone to track elapsed run time and distance during an active run without requiring an Apple Watch.

#### Scenario: Start a phone-based run
- **WHEN** a runner starts a run on the iPhone
- **THEN** the app begins tracking elapsed time and distance using the phone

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

### Requirement: Support continuous runs without pause handling
The MVP SHALL treat an active run as continuous and SHALL NOT provide pause or resume behavior.

#### Scenario: Runner completes a continuous run
- **WHEN** the runner ends the active run
- **THEN** the app stops run tracking and does not offer pause or resume controls

### Requirement: Show post-run statistics
After a run ends, the app SHALL show a run summary with distance in the selected distance unit, elapsed time, average pace, and target pace, and SHALL let the runner exit the run view to return to the app's main view.

#### Scenario: Review completed run
- **WHEN** the runner ends a run
- **THEN** the app presents the run summary with distance in the selected distance unit, elapsed time, average pace, and target pace

#### Scenario: Exit completed run view
- **WHEN** the runner exits the completed run view
- **THEN** the app returns to its main view

### Requirement: Convert target rate when units change
The app SHALL round each conversion to the nearest selectable value when the new format is applied. Pace durations SHALL use whole seconds and speed SHALL use whole numbers in the selected units. The next run SHALL use the target displayed by the wheel.

#### Scenario: Convert pace to speed
- **WHEN** a runner switches a target of 10:00 minutes per mile to miles per hour
- **THEN** the target display shows 6 miles per hour and the next run uses 6 miles per hour

#### Scenario: Convert pace between distance units
- **WHEN** a runner switches a target of 10:00 minutes per mile to minutes per kilometer
- **THEN** the target display shows 6:13 per kilometer and the next run uses exactly 6 minutes and 13 seconds per kilometer

#### Scenario: Return to the original units
- **WHEN** a runner switches units or format repeatedly and returns to the original format without editing the wheel value
- **THEN** the original target is displayed and the tracking target has not drifted

#### Scenario: Convert below the first wheel increment
- **WHEN** a runner selects a format in which the converted target would fall below the lowest selectable value
- **THEN** the wheel selects the smallest in-range value and the next run uses that displayed target

#### Scenario: Edit a converted target
- **WHEN** a runner edits a wheel value after switching units and then chooses another format
- **THEN** the app converts from the edited rate

### Requirement: Remember the target and preferred rate format
The app SHALL restore the last displayed target, selected format, and units on launch. With no saved target or format, it SHALL start in Pace mode with a target equivalent to 10 minutes per mile, rounded to the nearest whole second in the selected units. It SHALL default to minutes per mile for US and UK measurement settings and minutes per kilometer for metric settings.

#### Scenario: Reopen after switching formats
- **WHEN** a runner changes rate formats and reopens the app without editing the wheel value
- **THEN** the app restores the same selected format, units, and rounded wheel value

#### Scenario: Restore an earlier value after reopening
- **WHEN** a runner switches formats without editing, reopens the app, and switches back to the earlier format
- **THEN** the app restores the earlier wheel value and uses it for the next run

#### Scenario: Upgrade with a saved target
- **WHEN** a runner opens the updated app with an existing saved target
- **THEN** the wheel restores the original minutes-per-mile format and keeps the saved value when it falls within the pacing range regardless of the iPhone's measurement preference

#### Scenario: Choose initial units from the iPhone
- **WHEN** a runner opens the app without saved preferences on an iPhone with a metric measurement preference
- **THEN** the wheel starts in Pace mode at 6:13 per kilometer

#### Scenario: Use miles on first launch
- **WHEN** a runner opens the app without saved preferences on an iPhone with a US or UK measurement preference
- **THEN** the wheel starts in Pace mode at 10:00 per mile

#### Scenario: Preserve a choice when the device preference changes
- **WHEN** a runner changes the iPhone's measurement preference after selecting units in Pacerr
- **THEN** Pacerr keeps the runner's saved units and displayed target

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
