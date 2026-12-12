## Purpose

Let a runner rehearse a timing plan on a measured track using explicit lap marks instead of GPS distance.

## ADDED Requirements

### Requirement: Set up a manual track rehearsal

Pacerr SHALL offer an optional Track Rehearsal mode on iPhone and Apple Watch alongside ordinary GPS pacing. Setup SHALL accept a measured lap length and a valid target pace or lap time. A run SHALL retain those settings until it ends and SHALL NOT use GPS to measure lap distance.

#### Scenario: Configure a measured track

- **WHEN** the runner chooses Track Rehearsal and enters a 400 m lap and a 2:00 lap target
- **THEN** Pacerr shows those values before Start and uses them for each completed lap

#### Scenario: Keep ordinary pacing available

- **WHEN** the runner does not choose Track Rehearsal
- **THEN** ordinary GPS pace setup and recording are unchanged

### Requirement: Compare confirmed lap marks with the timing plan

Pacerr SHALL use elapsed timestamps for deliberate lap marks and show actual lap time, per-lap time difference, and cumulative time ahead or behind the plan. It SHALL distinguish those results without relying on color and prevent duplicate activation from counting another lap. It SHALL NOT present an estimate between marks as measured position or pace.

#### Scenario: Compare consecutive lap marks

- **WHEN** the target is 2:00 per lap and marks occur at 1:58 and 4:05 elapsed
- **THEN** Pacerr reports the first lap 2 seconds ahead and the second lap 7 seconds behind
- **AND** the cumulative comparison is 5 seconds behind

#### Scenario: Receive a duplicate or accidental rapid repeat

- **WHEN** a duplicate or inadvertent rapid repeat follows an accepted lap activation
- **THEN** Pacerr records no additional lap and preserves the existing marks

### Requirement: Review a track rehearsal without inventing a final lap

Pacerr SHALL provide accessible lap marking and a deliberate End Run action on both devices. Apple Watch SHALL support authorized track rehearsal without an iPhone nearby. The summary SHALL count only marked laps and SHALL distinguish total elapsed time from lap timing and unmarked time after the last lap.

#### Scenario: Finish on Watch with the phone out of reach

- **WHEN** the runner marks laps on the Watch and confirms End Run after the last mark
- **THEN** the Watch shows the marked laps and measured timing without requiring the iPhone or internet
- **AND** it identifies the unmarked tail separately and does not add another lap or its distance
