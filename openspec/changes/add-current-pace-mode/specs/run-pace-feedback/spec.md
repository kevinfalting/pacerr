## ADDED Requirements

### Requirement: Start a run without a target
Pacerr SHALL offer a free Current Pace mode alongside the existing target-based run setup. The runner SHALL be able to select it before starting, without setting a target. The default for existing and new installations SHALL remain the target-based flow unless the runner selects Current Pace. The two modes SHALL preserve the saved target and rate preferences independently of the mode selection. The selected mode SHALL apply for the entire run.

#### Scenario: Start a Current Pace run
- **WHEN** the runner selects Current Pace on the setup screen
- **THEN** the target editor is not shown and Start Run is available subject to the existing location requirements
- **AND** starting does not attach a target or generate an ahead/behind comparison

#### Scenario: Return to a target run
- **WHEN** the runner returns to target-based setup after using Current Pace
- **THEN** the previously saved target and its format are still available

### Requirement: Show a live measured rate without comparison
During a Current Pace run, Pacerr SHALL show the measured recent pace or speed as the primary value, labeled in the selected rate format and units. The rate SHALL use accepted in-run GPS segments and sample timestamps, aggregate distance over time across a short recent window, and remain distinct from whole-run average. The display SHALL stay neutral and SHALL NOT show a target, ahead/behind values or colors, or emit target-comparison cues. Changing display units SHALL reformat the same underlying measurement without restarting the run.

#### Scenario: Display a recent pace
- **WHEN** the runner has enough reliable recent in-run movement for an estimate
- **THEN** Pacerr displays the measured recent rate as the primary value, for example 8:42 /mi
- **AND** it shows elapsed time and distance without comparing the runner with any target

#### Scenario: Wait for reliable pace data
- **WHEN** there is not enough accepted in-run movement, the estimate has gone stale, or location access is lost
- **THEN** Pacerr shows a neutral unavailable state and the applicable location or waiting guidance rather than a stale numeric rate
- **AND** elapsed time and the ability to end the run remain available
- **AND** when usable tracking returns Pacerr calculates a fresh rate without bridging the invalid interval

#### Scenario: Handle stationary or noisy samples
- **WHEN** recent fixes do not show measurable movement under the GPS quality policy
- **THEN** Pacerr does not report a finite time-per-distance pace or a GPS-jitter spike, and distinguishes not moving from GPS unavailable when the data supports it

#### Scenario: Return to the same run after locking the phone
- **WHEN** a runner reopens Pacerr after continuing a Current Pace run with the phone locked
- **THEN** the same run reflects authorized background tracking progress and only displays a numeric rate if the estimate is fresh

## MODIFIED Requirements

### Requirement: Set a target pace
For target-based runs, the app SHALL let a runner set a target before starting a run using scroll wheels without typing. In Settings, the runner SHALL be able to select time per distance or distance per time, using feet, meters, yards, miles, or kilometers and seconds, minutes, or hours. The wheels SHALL offer only positive whole values equivalent to 0.5 through 30 miles per hour. The app SHALL omit unit pairs with no such value. Speed SHALL use one wheel that displays whole numbers.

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
For target-based runs only, the app SHALL compare measured progress with the distance implied by the target pace and time since the first fix of the first accepted in-run segment. It SHALL use sample timestamps to measure segment duration, apply the same eligibility rules in foreground and background, and smooth the displayed gap.

#### Scenario: Runner is ahead
- **WHEN** the smoothed measured distance is greater than the distance implied by the target pace
- **THEN** the displayed pace gap is a positive number in the selected gap unit

#### Scenario: Runner is behind
- **WHEN** the smoothed measured distance is less than the distance implied by the target pace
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

### Requirement: Make pace gap glanceable
During a target-based run with available pace feedback, the primary display SHALL show one large signed number in the selected gap unit, with a green background for a positive or zero gap and a red background for a negative gap. While a run has precise access but lacks a usable segment, the primary display SHALL show a waiting message on a neutral background. If permissions prevent pace feedback, it SHALL instead explain how to restore access.

#### Scenario: Display positive gap
- **WHEN** the displayed pace gap is positive
- **THEN** the app shows the positive value in the selected gap unit and a green background

#### Scenario: Display negative gap
- **WHEN** the displayed pace gap is negative
- **THEN** the app shows the negative value in the selected gap unit and a red background

#### Scenario: Display on target
- **WHEN** the displayed pace gap is zero
- **THEN** the app shows zero in the selected gap unit on a green background

#### Scenario: Ready GPS before the first pace reading
- **WHEN** a runner starts after warm-up and has a fresh in-run fix but no accepted in-run segment
- **THEN** the indicator shows GPS ready while the primary display shows the neutral waiting message

#### Scenario: Precise Location is disabled during a run
- **WHEN** Precise Location is off during an active run
- **THEN** the primary display explains that pace feedback requires Precise Location and offers the iPhone Settings shortcut
- **AND** when precise access returns, the display can show the waiting state until another usable segment arrives

#### Scenario: Gap unit changes while pace is unavailable
- **WHEN** the runner changes the selected gap unit before a pace reading is available
- **THEN** the first available gap uses the newly selected unit

### Requirement: Show post-run statistics
After a run ends, the app SHALL show a summary with distance in the selected distance unit, elapsed time since Start Run, and average pace. The summary SHALL include target pace only for target-based runs. Average pace SHALL use time since the first fix of the first accepted in-run distance segment when recorded distance is positive. The app SHALL let the runner exit the summary and return to the main view.

#### Scenario: Review completed run
- **WHEN** the runner ends a run
- **THEN** the app presents the run summary with distance in the selected distance unit, elapsed time, average pace, and target pace

#### Scenario: Review a run with a delayed GPS start
- **WHEN** the runner ends a run after recording positive distance following a delay acquiring GPS
- **THEN** average pace excludes the initial time before the first fix of the first accepted segment
- **AND** elapsed time includes the delay

#### Scenario: End without a usable distance segment
- **WHEN** the runner ends the run before accepting a distance segment
- **THEN** the summary shows zero distance and reports average pace as unavailable

#### Scenario: Exit completed run view
- **WHEN** the runner exits the completed run view
- **THEN** the app returns to its main view

#### Scenario: Review a Current Pace run
- **WHEN** the runner ends a Current Pace run
- **THEN** the summary shows distance, elapsed time, and average pace when available, without a target or pace-gap result

### Requirement: Show target and average in the selected rate format
The app SHALL present the active and completed run’s target, when present, and the completed run’s average using the current rate format and units. A display change SHALL preserve the actual target and recorded average for that run. The app SHALL display live total distance using the selected distance unit.

#### Scenario: Review a run started with a speed target
- **WHEN** a runner starts a run with a target in kilometers per hour and ends it with enough data to calculate an average, without changing settings
- **THEN** the active target and the summary’s target and average are shown in kilometers per hour

#### Scenario: Reformat an active or completed run
- **WHEN** a runner changes from minutes per mile to minutes per kilometer during an active run or from the run summary
- **THEN** the applicable target and average labels use minutes per kilometer and refer to the same underlying rates as before

#### Scenario: Change units without an available average
- **WHEN** a runner changes the rate format for a summary with too little data to calculate an average
- **THEN** the average remains unavailable in the new format
