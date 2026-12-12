## Purpose

Let friends combine measured legs on their own routes and schedules through a private, route-free relay baton they share themselves.

## ADDED Requirements

### Requirement: Contribute an eligible leg on your own schedule

Pacerr SHALL offer an optional ordered relay with assigned leg distances and a team time goal. A runner SHALL explicitly start and finish their run and confirm adding their leg. Team progress SHALL include only accepted leg distances and time, not waiting between legs. Pacerr SHALL NOT claim distance or crossing time from unavailable data.

#### Scenario: Complete a relay leg on a different route

- **WHEN** the runner finishes and accepts a valid assigned leg after receiving a baton at any time
- **THEN** Pacerr shows updated cumulative measured distance, running time and the difference from the team goal at that distance
- **AND** no route match, synchronized start, or time between runners is required or counted

#### Scenario: No trustworthy assigned-distance crossing is available

- **WHEN** the runner finishes short or the available record cannot establish the assigned-distance crossing without inventing data
- **THEN** Pacerr explains that the leg cannot be scored and leaves the baton unchanged

### Requirement: Share the next leg by deliberate offline file handoff

Pacerr SHALL create and import a bounded, versioned baton file offline and disclose its fields before sharing through the native file interface. The baton SHALL contain only the plan, an opaque relay identifier and ordered aggregate leg results, without coordinates, absolute timestamps, personal information, or Health data. Pacerr SHALL NOT upload or send the baton automatically.

#### Scenario: Pass a baton to the next runner

- **WHEN** the sender explicitly shares a completed leg's baton and the next runner previews and imports it
- **THEN** the next runner sees the same plan, accepted totals and next leg without a Pacerr account
- **AND** importing does not start a run or alter the ordinary run screen

### Requirement: Handle invalid, repeated or divergent relay files safely

Pacerr SHALL validate imports before applying them, recognize repeated identical batons, and not silently replace or combine competing leg histories. It SHALL NOT represent an imported baton as a verified result or proof of identity.

#### Scenario: Receive the same baton or competing copies

- **WHEN** the runner imports a repeat copy or receives competing histories for the same relay
- **THEN** an identical baton adds no second contribution and competing histories remain separate until resolved

#### Scenario: Attempt to import unreadable or invalid data

- **WHEN** the file is invalid, oversized, or has an unsupported version
- **THEN** Pacerr explains the import failure and preserves existing relay state
