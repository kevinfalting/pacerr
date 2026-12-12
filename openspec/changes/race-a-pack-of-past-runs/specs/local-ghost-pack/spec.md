## Purpose

Let runners race a bounded pack of their own past efforts, privately and offline, without requiring an identical route.

## ADDED Requirements

### Requirement: Eligible local pack
Pacer SHALL offer an opt-in Ghost Pack with two to five replayable local history efforts and a single selected finish distance. Each effort SHALL have an evidenced crossing of that distance and a compatible elapsed-time policy. Only the replay prefix through the common finish SHALL count; no route identity SHALL be required.

#### Scenario: Pick comparable efforts from different routes
- **WHEN** the runner picks two or more compatible local runs with an evidenced 5K crossing
- **THEN** the pack is available offline at 5K even when the recorded routes or total run lengths differ

#### Scenario: Prevent unproved finish
- **WHEN** a source run ends short or its recording cannot establish the common finish crossing
- **THEN** the run is not selectable for that distance

### Requirement: Deterministic live and finish place
Pacer SHALL rank unfinished entries by covered distance at common elapsed time and rank finished entries ahead of unfinished entries by evidenced crossing time. Place SHALL be one plus the count strictly ahead using shared comparison precision; equal values SHALL share place and use stable display order. Pacer SHALL preserve the pack denominator and withhold place if missing evidence could change it.

#### Scenario: Rank a complete pack
- **WHEN** five ghosts are selected and exactly two are strictly ahead
- **THEN** the runner sees third of six, with any tie indicated rather than broken by list order

#### Scenario: Respect missing coverage
- **WHEN** a location or replay gap makes it impossible to determine whether another entry is ahead or tied
- **THEN** Pacer displays place as unavailable instead of interpolating across unsupported coverage or reducing the pack size

#### Scenario: Finish once at the common distance
- **WHEN** the runner crosses the common finish with evidence
- **THEN** Pacer freezes final place using evidenced crossing times and does not extrapolate beyond the finish

#### Scenario: End before the common finish
- **WHEN** the runner ends the session without an evidenced crossing of the common finish
- **THEN** Pacer marks the challenge incomplete and does not assign a final place

### Requirement: Explain the fastest ghost's gain
After the challenge, Pacer SHALL compare the runner with the fastest selected ghost at shared distance checkpoints. It SHALL identify the split where that ghost gained the most time on the runner if that gain is positive and evidenced across both split boundaries.

#### Scenario: Explain a late lead
- **WHEN** the fastest ghost gained the most evidenced time between 3 km and 4 km
- **THEN** the summary identifies that split and the time gained, without claiming a shared geographic location

#### Scenario: Avoid unsupported post-run claims
- **WHEN** no split has a positive gain that both runs can evidence
- **THEN** the summary does not identify a split as the biggest gain

### Requirement: Optional native offline experience
Pacer SHALL leave ordinary runs unchanged with Ghost Pack off. Pacer SHALL support the challenge on iPhone and phone-free Apple Watch when the selected curves are available locally. Launching, ranking, and reviewing a pack SHALL NOT depend on a backend or publicly share any run information.

#### Scenario: Watch starts without phone
- **WHEN** the runner leaves their phone behind and starts with a complete local pack on Watch
- **THEN** the Watch shows the challenge and compact place without needing network access

#### Scenario: Watch is missing selected history
- **WHEN** a selected curve is not available locally on Watch
- **THEN** Pacer explains why the challenge cannot start and keeps ordinary runs available
