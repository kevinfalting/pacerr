## Purpose

Let runners request current pace feedback through Siri without changing a run or enabling recurring audio.

## ADDED Requirements

### Requirement: Answer the live pace gap on request

Pacerr SHALL expose a named Siri query for the active run's current pace gap. It SHALL use the same fresh gap, displayed precision, and selected gap units as the live run view. The query SHALL be read-only and SHALL NOT depend on automatic audio cues.

#### Scenario: Ask for a measurable gap

- **WHEN** Siri invokes the query during an active run with valid live feedback showing a gap of positive 30 feet
- **THEN** the response identifies the runner as 30 feet ahead in their selected units

#### Scenario: Ask with a near-zero gap

- **WHEN** the current gap rounds to zero at the displayed precision
- **THEN** Siri reports On target without pairing zero with Ahead or Behind

#### Scenario: Ask within the displayed on-target tolerance

- **WHEN** the live view shows an On target status and a nonzero gap
- **THEN** the reply can state On target with the matching gap and does not imply that the qualitative tolerance changes the numeric result

### Requirement: Handle unavailable feedback safely

The query SHALL distinguish no active run from an active run without current pace feedback and SHALL NOT use a stale gap or a past result. When system restrictions prevent a reliable live answer, Pacerr SHALL preserve the run and rely on system guidance or explain how to check pace in the app when it can return a dialog.

#### Scenario: GPS has gone stale

- **WHEN** an active run no longer has a usable live reading
- **THEN** Siri reports that live pace is unavailable without returning the last known gap

#### Scenario: No active run

- **WHEN** no run is active when Pacerr handles the query
- **THEN** Siri says there is no active run and does not read the last run's result

#### Scenario: Answer through supported lock-screen Siri

- **WHEN** iOS permits Siri to invoke the query while locked and Pacerr can read fresh active-run state
- **THEN** Siri returns the same live gap without requiring the runner to open Pacerr, and the run continues unchanged
- **AND** the response includes no route, Health information, or run history
