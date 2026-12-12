## Purpose

Let a runner hear the relative position of a local pace ghost without looking at the screen or hearing spoken metrics.

## ADDED Requirements

### Requirement: Enable and preview ghost footsteps explicitly

Pacerr SHALL keep Audible Ghost off by default and offer a labeled preview in Settings for the ghost ahead, alongside, and behind. It SHALL offer an explicitly chosen distinguishable nonspatial option or silence when direction cannot reliably be heard. It SHALL NOT add controls to the live run screen.

#### Scenario: Choose audible ghost without speech

- **WHEN** a runner previews and enables Audible Ghost but has not enabled spoken cues
- **THEN** supported output uses the chosen ghost footsteps and does not turn on speech

### Requirement: Translate a valid local ghost comparison into gentle cues

Pacerr SHALL use fresh available local ghost data to produce bounded cues for meaningful changes in the ghost's relative position. It SHALL NOT expose coordinates, interrupt or duck unrelated media, play through the speaker after headphone route loss, or change normal tracking and haptics.

#### Scenario: The ghost falls back toward the runner

- **WHEN** a valid ghost comparison moves from the ghost being ahead toward alongside
- **THEN** Pacerr can play short distinguishable cues for that progression without requiring screen interaction

#### Scenario: Another enabled audio cue takes priority

- **WHEN** an enabled pace announcement or tone would overlap the ghost cue
- **THEN** the ghost cue is skipped rather than masking that output or playing later

### Requirement: Stop cues when they are no longer useful

Pacerr SHALL stop ghost output when comparison goes stale, the runner disables it, the ghost race ends, or the system prevents timely playback. It SHALL NOT replay missed cues or claim support for locked phone or standalone Watch configurations not validated on physical devices.

#### Scenario: Playback becomes unavailable during a race

- **WHEN** the headphone route disconnects or the local ghost comparison becomes stale
- **THEN** ghost audio stops, no stale cue is replayed, and pacing continues
