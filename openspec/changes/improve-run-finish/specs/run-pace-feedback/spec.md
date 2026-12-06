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

### Requirement: Lead completed-run summary with the target outcome
The completed-run summary SHALL lead with a visible and accessible comparison of the measured average with the original target. It SHALL report faster than, on, or slower than target using underlying rates, and the difference in the selected rate format when nonzero. If rounding would show a nonzero difference as zero, it SHALL show a below-increment difference. If no average is available, the comparison SHALL say it is unavailable.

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

#### Scenario: End without a usable distance segment
- **WHEN** the runner ends the run before accepting a distance segment
- **THEN** the summary reports that target comparison is unavailable rather than inferring success or failure
