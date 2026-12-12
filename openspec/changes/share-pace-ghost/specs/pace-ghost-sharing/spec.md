## Purpose

Let a runner share a route-free pace opponent for offline replay on another device without sharing where or when they ran.

## ADDED Requirements

### Requirement: Share only a pace ghost by explicit action

Pacerr SHALL offer an explicit offline file export for an eligible saved run and disclose that relative time and distance are included. The versioned file SHALL carry only the interoperable elapsed-time and cumulative-distance replay profile and its continuity boundaries. It SHALL NOT contain route coordinates, health data, names, absolute dates, personal identifiers, or the source run ID. Pacerr SHALL NOT upload or automatically send it.

#### Scenario: Export from saved history

- **WHEN** the runner chooses to share a ghost from an eligible saved run
- **THEN** Pacerr offers a portable ghost through the platform share interface without creating a Pacerr account or sending it itself
- **AND** the file includes the same relative progress and gaps but none of the original route or identifying metadata

#### Scenario: Cancel the share

- **WHEN** the runner cancels before selecting a destination
- **THEN** Pacerr does not send the ghost or modify the saved run

### Requirement: Validate and import a portable ghost locally

Pacerr SHALL validate a ghost against its supported version, field schema, bounded size and sample limits, and replay timing, distance, and continuity rules. It SHALL preview a valid ghost and require explicit acceptance before saving it locally. It SHALL reject incompatible or malformed files without side effects.

#### Scenario: Open and accept a valid ghost offline

- **WHEN** a runner previews and accepts a compatible ghost file while offline
- **THEN** Pacerr saves it as a selectable reference, not an actual workout
- **AND** opens no network connection and does not start a run or replace the active reference

#### Scenario: File is invalid or incompatible

- **WHEN** a file has an unknown version, exceeds size or sample limits, or contains invalid data or unsupported fields
- **THEN** Pacerr explains why it could not import the file and leaves saved runs and ghosts unchanged

### Requirement: Match the original replay semantics

An imported ghost SHALL use the same elapsed-time and cumulative-distance comparison rules as a local ghost. Pacerr SHALL preserve the profile's boundaries and SHALL NOT turn missing measurement periods into an estimated path or continued pace.

#### Scenario: Race a friend's ghost on a different route

- **WHEN** the runner selects an imported ghost and records a run at a different location
- **THEN** Pacerr compares progress at the same elapsed time where both are measurable
- **AND** it withholds the comparison where the reference has no usable data
