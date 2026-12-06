## Purpose

Enable two consenting runners to cooperate privately by staying within individually chosen pace bands during the same round.

## ADDED Requirements

### Requirement: Opt-in cooperative round
Pacer SHALL offer Pace Duet for exactly two consenting participants with individually selected pace bands, an agreed fixed duration, and shared relative start alignment. A round SHALL NOT change ordinary solo runs or require network connectivity for standalone solo pacing.

#### Scenario: Runners choose different targets
- **WHEN** both participants accept a duet and the shared start is confirmed
- **THEN** each participant is evaluated against their own selected band during the same round window

#### Scenario: Start cannot be aligned
- **WHEN** the devices cannot confirm a shared start within the supported tolerance
- **THEN** Pacer does not start a scored round and keeps solo pacing available

### Requirement: Fixed-window joint score
Pacer SHALL credit only simultaneous in-band time evidenced by fresh, valid observations from both runners on an agreed session-relative timeline. The score denominator SHALL be the full agreed window; invalid, missing, stale, or conflicting observations SHALL provide no credit or shared measured coverage.

#### Scenario: A signal goes missing
- **WHEN** either runner's status is missing or stale for part of the round
- **THEN** that part earns no credit or shared coverage and the denominator does not shrink

#### Scenario: Both runners hold different bands
- **WHEN** both runners are validly in their own bands for six minutes of a ten-minute round and coverage meets the minimum
- **THEN** the agreed score is 60 percent

### Requirement: Result integrity and disclosure
Pacer SHALL disclose joint in-band duration, planned duration, and valid shared measurement coverage. Pacer SHALL suppress an official score when a round ends early, shared coverage is below the agreed minimum, or the peers cannot agree on the final result.

#### Scenario: Too little comparable data
- **WHEN** a completed round fails its coverage threshold
- **THEN** the result states it is unscored and explains the coverage shortfall

#### Scenario: A runner ends early
- **WHEN** a participant leaves before the planned end
- **THEN** the game is marked incomplete and no shorter-window score is awarded

### Requirement: Private minimal sharing
Pacer SHALL send a consenting partner only the pace-band status or changes, relative timing, and transient control metadata needed for the duet. Pacer SHALL NOT share route, raw pace, GPS samples, or individual bands; store runner or session data on a Pacer backend; or offer public results, rankings, or stakes.

#### Scenario: A participant revokes consent
- **WHEN** a participant withdraws consent or exits
- **THEN** their device stops sharing status and removes their ability to receive further live status

### Requirement: Platform interoperability without core dependency
Pacer SHALL reuse the approved cross-platform live-session foundation for duet connectivity, with common timing and scoring semantics across supported clients. Pacer SHALL preserve standalone solo Watch pacing and SHALL NOT depend on Watch-only networking for this capability.

#### Scenario: No supported multiplayer connection
- **WHEN** a device lacks a supported duet connection
- **THEN** it continues to support its normal solo run experience without offering a scored duet session
