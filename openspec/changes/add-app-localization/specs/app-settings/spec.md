## ADDED Requirements

### Requirement: Choose an app language in Settings

Settings SHALL offer System Default and each complete bundled app language, displaying each language name in that language. A valid selection SHALL persist and apply immediately to Pacerr-controlled presentation without a restart or a separate save action. It SHALL NOT change the current run state, the underlying pacing target, the selected units, or the recorded statistics.

#### Scenario: Set a language during a run
- **WHEN** a runner opens Settings during an active run and selects a different supported language
- **THEN** Settings and the live run use the selected language without requiring a relaunch
- **AND** elapsed time and tracking continue in the same run with the same target, accumulated distance, and units

#### Scenario: Change language in the run summary
- **WHEN** a runner changes the language from Settings on a completed run
- **THEN** dismissing Settings shows the same summary in the new language with unchanged underlying results

#### Scenario: Restore and clear an override
- **WHEN** a runner selects an explicit language, relaunches Pacerr, and later selects System Default
- **THEN** the explicit language survives the relaunch
- **AND** selecting System Default changes to the best supported device preference immediately and restores automatic language selection

#### Scenario: Upgrade with saved preferences
- **WHEN** a runner upgrades from a version without a saved language selection
- **THEN** language defaults to System Default without changing saved units, rate format, or target choices

## MODIFIED Requirements

### Requirement: Access Settings from every run screen
Pacerr SHALL provide a visible, accessible Settings gear at the top trailing edge of run setup, the active run, and the run summary. Settings SHALL be dismissible back to the current run screen without resetting it.

#### Scenario: Open Settings from a run screen
- **WHEN** a runner taps the Settings gear on setup, an active run, or a summary
- **THEN** Pacerr opens the same Settings page and dismissal returns the runner to that screen with its state intact

#### Scenario: Open Settings in a right-to-left language
- **WHEN** the resolved app language uses right-to-left reading order
- **THEN** the Settings gear remains at the top trailing edge, on the left in that layout
