## Purpose

Let runners replay curated landmark performances as transparent pacing references without sharing a route or relying on the network.

## ADDED Requirements

### Requirement: Distribute only reviewed performance profiles

Pacerr SHALL bundle only profiles with documented timing provenance, attribution, and permission to distribute the material used. The catalog SHALL identify the source and split timing basis when known. It SHALL NOT include unapproved name, likeness, or branding uses or imply athlete endorsement.

#### Scenario: A proposed entry does not have adequate rights evidence

- **WHEN** the release review cannot verify timing provenance or permission to distribute the material
- **THEN** Pacerr excludes the entry from the distributed catalog

#### Scenario: Read the source offline

- **WHEN** a runner views an approved catalog entry offline
- **THEN** Pacerr shows its local source credit, timing basis when known, and available split coverage

### Requirement: Distinguish observed splits from estimates

Pacerr SHALL adapt validated split checkpoints to the versioned route-free ghost timeline. It SHALL identify documented split values as sourced and distances between eligible consecutive splits as estimated. It SHALL withhold comparison where timing coverage is absent and SHALL NOT fabricate GPS, unrecorded checkpoint values, or progress beyond the supported interval.

#### Scenario: Replay between two reviewed checkpoints

- **WHEN** the live run's elapsed time falls between reviewed consecutive checkpoints with continuous coverage
- **THEN** Pacerr uses the ghost replay interpolation and labels the ghost progress estimated

#### Scenario: Replay within an uncovered interval

- **WHEN** the reference has no reviewed coverage for the live elapsed time
- **THEN** Pacerr does not show a numeric comparison for that interval and the local run continues

### Requirement: Race a curated ghost without the original course

Pacerr SHALL let a runner choose an installed profile and compare it at equal elapsed time through normal local ghost replay without requiring the original route, an account, or a network connection. On Watch configurations supporting independent ghost replay, installed curated profiles SHALL work with the phone unreachable.

#### Scenario: Use an installed profile while offline

- **WHEN** the runner chooses an installed profile, starts the run, and follows a different course while offline
- **THEN** Pacerr compares recorded progress against that profile without location matching or transmitting run data
