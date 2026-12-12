## Purpose

Let runners see where they gained or lost time against a ghost across matched distance intervals after a run.

## ADDED Requirements

### Requirement: Compare completed rematches by distance splits

For a completed ghost rematch on iPhone, Pacerr SHALL offer a local split breakdown for one-mile or one-kilometer intervals. It SHALL use the reference frozen for that run and compare elapsed durations over the same distance interval. It SHALL show both split times and label the difference as faster, slower, or the same displayed time without relying on color.

#### Scenario: Review a rematch that followed a different route

- **WHEN** a runner who used a ghost opens a completed rematch while offline
- **THEN** Pacerr compares matching distance intervals using both runs' measured progress, without matching GPS coordinates

#### Scenario: Gain time in one split and lose time in the next

- **WHEN** a runner reaches one mile at 8:00 and two miles at 16:35, and the ghost reaches those distances at 8:10 and 16:30
- **THEN** the first split is 10 seconds faster and the second is 15 seconds slower

#### Scenario: Review results without a selected ghost

- **WHEN** a runner opens a completed run that did not use a ghost
- **THEN** Pacerr shows the normal results without a rematch comparison

### Requirement: Withhold unsupported split comparisons

Pacerr SHALL compare only full intervals with supported boundary crossings and continuous coverage in both runs. It SHALL NOT fill or interpolate across gaps or extrapolate past recorded distance. Pacerr SHALL explain unavailable intervals and omitted unmatched tails without changing the original results.

#### Scenario: One interval crosses a measurement gap

- **WHEN** either timeline lacks coverage needed for a split but both timelines fully support a later split
- **THEN** the first split is unavailable and the later split remains comparable without incorporating missing time

#### Scenario: One run stops before the next full split

- **WHEN** a ghost covers two full splits but the rematch covers only one full split and part of the second
- **THEN** Pacerr compares the first split if supported and explains the unmatched remainder without creating a second comparison

#### Scenario: No full split can be compared

- **WHEN** the rematch is too short or both timelines lack the coverage needed for any matching split
- **THEN** Pacerr explains why no split comparison is available and keeps the regular summary usable
