## Purpose

Let a runner take recorded Pacerr GPS tracks to compatible apps using a standard GPX file.

## ADDED Requirements

### Requirement: Export a completed run manually
Pacerr SHALL offer GPX export on completed results, including results opened from Run History. It SHALL generate a file offline and present the iOS share sheet, including Save to Files. Pacerr SHALL explain that the file contains precise locations and timestamps before handoff and SHALL NOT automatically transmit an export.

#### Scenario: Save a completed run to Files offline
- **WHEN** the runner requests GPX export for a completed run with an exportable route while offline
- **THEN** the app discloses the presence of precise locations and timestamps and offers the generated file through the iOS share sheet
- **AND** the runner can save the file to the device using Files without an external account

#### Scenario: Share a run opened from history
- **WHEN** the runner reopens a saved run with an exportable route and chooses GPX export
- **THEN** the exported track is based on that run's recorded route, not the current location or a newer run

#### Scenario: Cancel a share
- **WHEN** the runner cancels GPX export or dismisses the share sheet without choosing a destination
- **THEN** Pacerr does not send the track or change the saved run

#### Scenario: Export cannot be generated
- **WHEN** the app cannot generate the GPX file
- **THEN** it explains the failure, does not share a partial file, and allows retry without changing the saved run

### Requirement: Preserve the recorded route in GPX
The exported file SHALL be a GPX 1.1 activity track with the recorded coordinates, original sample times, and ordered segment boundaries. Pacerr SHALL NOT invent points or bridge route breaks. When the completed run lacks a recorded distance segment, the app SHALL explain that no route can be exported and SHALL NOT produce an empty track.

#### Scenario: Export a run with a GPS interruption
- **WHEN** a completed route contains multiple recorded GPS segments separated by an interruption
- **THEN** the file contains separate ordered GPX track segments with the recorded latitudes, longitudes, and original times
- **AND** the file adds no synthetic timestamp or point across the interruption

#### Scenario: Review a timer-only run
- **WHEN** a run ends without a recorded distance segment and the runner looks for GPX export
- **THEN** the app explains why route export is unavailable without generating a file
