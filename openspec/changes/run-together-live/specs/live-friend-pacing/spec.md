## Purpose

Let two invited runners share recent pacing progress across iPhone and Android while protecting both routes and keeping each run independent.

## ADDED Requirements

### Requirement: Join a private mixed-platform session

Pacerr SHALL support an invite-only, two-runner session between compatible iPhone and Android devices. Both runners SHALL explicitly agree before any progress is shared. The session SHALL NOT require an account, public discovery, or a Pacerr-operated backend carrying run data.

#### Scenario: Invite a friend using the other platform

- **WHEN** one runner invites a friend on the other platform and both consent to the session
- **THEN** they can exchange fresh progress if a supported connection is established without publishing a profile or creating a shared recording

#### Scenario: Join is declined or the invite is invalid

- **WHEN** a runner declines or the invite is expired or has already been used
- **THEN** Pacerr does not send run data and both runners can continue using Pacerr on their own

### Requirement: Share recent pace without sharing location

Pacerr SHALL send only the elapsed run progress, cumulative distance, and availability needed to show recent friend pace, plus ephemeral session information. It SHALL NOT send route coordinates, absolute workout timestamps, identifiers from stored runs, or Health data, or retain the friend's stream after the session.

#### Scenario: Runners start at different times

- **WHEN** both runners have fresh usable progress but started their runs at different times
- **THEN** each can see the other's recent pace in their own selected units, separately from their own target feedback
- **AND** Pacerr does not label either runner ahead based on their unequal elapsed times

#### Scenario: Fresh progress is unavailable

- **WHEN** the friend is not running, their measurement is unavailable, or their last update is stale
- **THEN** Pacerr labels the friend's pace unavailable rather than showing old or invented pace as live

### Requirement: Keep recording local through connection failure

Each runner SHALL retain control of their own run. Pacerr SHALL use encrypted direct transport for the initial feature and SHALL NOT silently route progress through a relay. Leaving, failing to connect, or losing the connection SHALL NOT stop, pause, or change either local run.

#### Scenario: A network prevents a direct connection

- **WHEN** the phones cannot establish the supported direct path
- **THEN** Pacerr explains live sharing is unavailable, sends no run progress through a fallback relay, and allows both runners to continue solo

#### Scenario: A friend leaves or disconnects during a run

- **WHEN** the peer leaves or the connection drops
- **THEN** the local run remains active, Pacerr stops presenting stale peer pace as live, and no later connection can restart sharing after a runner explicitly leaves
