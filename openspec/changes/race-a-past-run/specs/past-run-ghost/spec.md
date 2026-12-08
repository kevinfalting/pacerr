## Purpose

Let a runner compare progress against a completed local run without needing the original route or a network.

## ADDED Requirements

### Requirement: Choose a completed past run as a benchmark

Pacerr SHALL let a runner select an eligible completed local run as an optional benchmark without starting a run. Partial runs and records without adequate measured elapsed/distance coverage SHALL be ineligible, with a reason. Starting a run SHALL freeze the selected reference for that run and set its elapsed comparison origin to Start Run.

#### Scenario: Race an earlier run at a different location

- **WHEN** a runner selects an eligible saved run and explicitly starts a new run offline in a different place
- **THEN** Pacerr compares the new run with that reference without matching or sending geographic locations

#### Scenario: The selected run cannot be replayed

- **WHEN** the runner reviews a partial run or a completed record without usable timed distance coverage
- **THEN** Pacerr explains why it cannot be used as a ghost and leaves the original record and ordinary pacing available

### Requirement: Compare measured distance at equal elapsed time

Pacerr SHALL compare measured cumulative distance against the reference's cumulative distance at the same elapsed time in a versioned, route-free curve. It SHALL interpolate only between measurements in one continuous segment and SHALL NOT invent values across GPS gaps or beyond measured coverage. The status SHALL remain distinct from the normal target gap.

#### Scenario: Show how far ahead of the past run

- **WHEN** fresh measurements show the current run is 80 feet farther than the reference at the same elapsed time with feet selected
- **THEN** Pacerr identifies the runner as 80 feet ahead of the past run in text and the selected units
- **AND** the normal target gap retains its existing meaning

#### Scenario: The reference or current measurement is unavailable

- **WHEN** the current measurement is stale or the reference has no continuous measurement coverage at the comparison time
- **THEN** Pacerr indicates that the past-run comparison is unavailable without presenting old or invented data
- **AND** the active run continues

#### Scenario: The reference has finished

- **WHEN** elapsed time exceeds the recorded reference duration
- **THEN** Pacerr indicates that the past run has finished and no longer presents a live ghost gap
- **AND** the current run continues until the runner ends it

#### Scenario: End the current run and start another

- **WHEN** the runner ends a ghost-paced run and later starts a new run without choosing a reference
- **THEN** Pacerr uses normal pacing without carrying over the previous ghost
