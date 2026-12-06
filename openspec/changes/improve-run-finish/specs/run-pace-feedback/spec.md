## ADDED Requirements

### Requirement: End an active run deliberately
The active-run screen SHALL provide a plainly labeled, accessible End Run control. Activating it SHALL request explicit confirmation with distinct End Run and Keep Running actions. The app SHALL continue tracking while confirmation is presented. Dismissing or cancelling the confirmation SHALL preserve the active run, and confirming SHALL end it only once.

#### Scenario: Activate End Run unintentionally
- **WHEN** a runner activates End Run and dismisses the confirmation or chooses Keep Running
- **THEN** the same run stays active without losing accrued progress
- **AND** elapsed time continues through the confirmation and its dismissal

#### Scenario: Confirm ending a run
- **WHEN** a runner confirms End Run
- **THEN** the app finalizes the run once using measurements through confirmation
- **AND** after successful completion presents the completed-run summary

## MODIFIED Requirements

### Requirement: Show post-run statistics
When the app presents the completed-run summary, it SHALL lead with a text and accessibility-readable outcome against that run's original target. If an average is available, the outcome SHALL distinguish faster than target, on target, and slower than target and SHALL show how much faster or slower in the selected rate format when the rates differ. The comparison SHALL use the underlying rates, not their rounded display labels, and SHALL NOT change when the display format changes. If an average is unavailable, the summary SHALL say the comparison is unavailable. If rounding would display a nonzero difference as zero, the app SHALL communicate that the difference is smaller than the minimum display increment. The app SHALL also show distance in the selected distance unit, elapsed time since Start Run, average pace, and target pace. Average pace SHALL use time since the first fix of the first accepted in-run distance segment when recorded distance is positive. The app SHALL let the runner exit the summary and return to the main view.

#### Scenario: Review completed run
- **WHEN** the runner ends a run
- **THEN** the app presents the run summary with distance in the selected distance unit, elapsed time, average pace, and target pace

#### Scenario: Review a measured result against the target
- **WHEN** the runner ends a run with enough data to calculate an average
- **THEN** the summary leads with whether the runner was faster than, on, or slower than target
- **AND** a faster or slower outcome includes the size of the rate difference in the selected format without relying on color

#### Scenario: A measured difference is smaller than the displayed increment
- **WHEN** the runner finishes faster or slower than target by an amount that would round to zero in the selected rate format
- **THEN** the summary preserves the measured direction and expresses the difference as below the minimum display increment rather than zero

#### Scenario: Switch formats from the completed summary
- **WHEN** the runner changes between pace and speed or changes units from a completed summary with a measured average
- **THEN** the difference and detail rates use the selected format
- **AND** the faster, on-target, or slower outcome remains unchanged

#### Scenario: Review a run with a delayed GPS start
- **WHEN** the runner ends a run after recording positive distance following a delay acquiring GPS
- **THEN** average pace excludes the initial time before the first fix of the first accepted segment
- **AND** elapsed time includes the delay

#### Scenario: End without a usable distance segment
- **WHEN** the runner ends the run before accepting a distance segment
- **THEN** the summary shows zero distance and reports average pace as unavailable
- **AND** the summary reports that target comparison is unavailable rather than inferring success or failure

#### Scenario: Exit completed run view
- **WHEN** the runner exits the completed run view
- **THEN** the app returns to its main view
