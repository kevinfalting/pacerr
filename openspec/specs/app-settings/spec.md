# app-settings Specification

## Purpose

Lets runners change and retain display preferences from run setup, the active run, and the run summary.

## Requirements

### Requirement: Access Settings from every run screen
Pacerr SHALL provide a visible, accessible Settings gear at the top right of run setup, the active run, and the run summary. Settings SHALL be dismissible back to the current run screen without resetting it.

#### Scenario: Open Settings from a run screen
- **WHEN** a runner taps the Settings gear on setup, an active run, or a summary
- **THEN** Pacerr opens the same Settings page and dismissal returns the runner to that screen with its state intact

### Requirement: Apply and remember display preferences
Settings SHALL contain controls for the supported pace or speed format and units, total distance in miles or kilometers, and pace gap in feet or meters. Pacerr SHALL apply and persist valid changes at selection time without a separate save action.

#### Scenario: Change units during a run
- **WHEN** a runner selects kilometers for distance, meters for gap, or a supported new rate format while a run is in progress
- **THEN** the live presentation reflects the selection without ending or pausing the run, changing the measured distance, or changing the actual pacing target

#### Scenario: Change units from a summary
- **WHEN** a runner changes units from the run summary and dismisses Settings
- **THEN** the same summary shows the selected units for the same run data

#### Scenario: Reopen after choosing units
- **WHEN** a runner relaunches Pacerr after changing a display preference
- **THEN** Pacerr restores the saved choice rather than reapplying device defaults

#### Scenario: Upgrade without the new distance settings
- **WHEN** a runner upgrades from a version with saved rate preferences but no separate distance or gap preferences
- **THEN** Pacerr keeps the saved rate selection and existing miles and feet displays

#### Scenario: Start on a metric device
- **WHEN** a runner starts Pacerr on a metric device with no saved choices
- **THEN** Pacerr defaults to kilometers for total distance and meters for pace gap
