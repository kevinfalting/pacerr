## Purpose

Offer optional route context on the iPhone without distracting from the pacing display.

## ADDED Requirements

### Requirement: Make the live map optional and quiet

Pacerr SHALL offer a locally persisted Show Run Map setting, off by default. When enabled during an active iPhone run, it SHALL show a subdued, noninteractive map without changing the existing hierarchy, ahead/behind cues, or control hit targets. Changes SHALL take effect without restarting or altering the run.

#### Scenario: Start a run with default settings

- **WHEN** a runner has not enabled Show Run Map
- **THEN** the existing run screen is shown and no basemap is requested for it

#### Scenario: Enable or disable the map mid-run

- **WHEN** a runner toggles the option in Settings during a run
- **THEN** map visibility changes without changing the timer, distance, target, or gap
- **AND** pacing and controls remain legible and usable without relying on color

### Requirement: Display only accepted run positions

The map SHALL depict only accepted samples of the current run, without joining known gaps or representing a stale position as current. It SHALL NOT request additional location authorization, change tracking or distance calculations, or transmit the recorded route to a Pacerr service.

#### Scenario: GPS drops out and returns

- **WHEN** the accepted position becomes stale and tracking later recovers
- **THEN** Pacerr does not present the stale position as current or imply a continuous route through the gap

### Requirement: Keep pacing independent from map availability

Pacerr SHALL NOT block run setup, recording, or display on loading a map. When basemap imagery is unavailable, Pacerr SHALL preserve the pace display and may draw available accepted segments on a plain background.

#### Scenario: Start a run with the map on and no data service

- **WHEN** the runner has no network connection and basemap imagery is unavailable
- **THEN** they can start, pace, and end the run normally using available GPS
