## Purpose

Offer optional hands-free pace guidance without disrupting the run or making the runner listen to continual prompts.

## ADDED Requirements

### Requirement: Configure pace audio during a run

Pacerr SHALL offer Off, Tones, and Spoken cues in existing Settings, with Off as the default. Each direction SHALL have an independent enable switch and positive distance threshold. Tones SHALL be distinct and explicitly previewable. Preferences SHALL persist and apply during the current run without resetting its state.

#### Scenario: Enable only a Behind cue

- **WHEN** the runner enables Behind at 100 feet and disables Ahead
- **THEN** Behind uses that threshold and Ahead makes no automatic sound

#### Scenario: Change settings or units during a run

- **WHEN** the runner changes audio settings or switches between feet and meters during a run
- **THEN** changes are available immediately without changing the measured run, and unit switches preserve the same physical thresholds
- **AND** no automatic cue plays solely because a preference changed

#### Scenario: Preview the selected tone

- **WHEN** the runner explicitly previews either selected tone in Settings
- **THEN** the tone plays where audio is available without emitting an automatic cue or modifying the live run

### Requirement: Cue once on a fresh boundary crossing

Pacerr SHALL use fresh, usable live pace feedback and emit at most one cue when the gap crosses an enabled boundary. A direction SHALL rearm only after returning inside by a defined margin. The app SHALL NOT emit cues during unavailable feedback, on the first reading after acquisition or reacquisition, or after the run ends.

#### Scenario: Cross the boundary and stay outside it

- **WHEN** a usable live gap crosses the enabled Behind boundary and remains outside despite small fluctuations
- **THEN** Pacerr plays one cue, without repeating until the direction rearms and another qualifying crossing occurs

#### Scenario: GPS returns with the runner already outside the boundary

- **WHEN** the live gap becomes unavailable and later returns outside a threshold
- **THEN** no stale or missed cue plays
- **AND** that direction rearms only after the gap returns sufficiently inside

### Requirement: Keep cues unobtrusive and optional

Automatic audio SHALL use a short directional tone or spoken instruction through the supported current route. It SHALL NOT pause or replace unrelated playback. When an authorized active run is ongoing, cues SHALL work with the iPhone locked where system policy permits. Unavailable audio SHALL NOT block tracking or produce delayed cues.

#### Scenario: Play a cue with the phone locked

- **WHEN** an enabled cue is earned on a locked, supported iPhone while other audio plays
- **THEN** the cue uses the current supported audio route, other playback continues, and tracking is unaffected

#### Scenario: Audio is not available

- **WHEN** system audio policy, interruption, or routing prevents timely playback
- **THEN** the run continues normally and the cue is dropped rather than replayed later
