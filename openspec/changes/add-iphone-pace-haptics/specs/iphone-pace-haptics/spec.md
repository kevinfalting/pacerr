## Purpose

Provide optional tactile pace cues on iPhone without making them a requirement for running or for using audio and Watch cues.

## ADDED Requirements

### Requirement: Enable native iPhone pace haptics independently

Pacerr SHALL offer a persistent iPhone haptics toggle, Off by default and independent of automatic audio and Watch haptic preferences. On a supported foreground iPhone it SHALL offer distinct, labeled Ahead and Behind pattern previews and use the shared pace boundaries for live cues. Changes SHALL NOT reset the run or emit an automatic cue.

#### Scenario: Run with iPhone haptics and audio off

- **WHEN** iPhone haptics are enabled, audio is Off, and fresh pace crosses an enabled boundary on a supported foreground iPhone
- **THEN** the selected iPhone produces a direction-identifying cue without a Pacerr tone or spoken instruction

### Requirement: Respect phone capability and cue freshness

Pacerr SHALL NOT promise or enable locked iPhone haptics without supported physical-device verification. It SHALL state when output is foreground-only or unavailable, skip stale, missed, and duplicate events, and keep the run and selected audio preferences intact.

#### Scenario: The phone locks or iOS prevents output

- **WHEN** iOS suspends haptics or the phone locks on a configuration without verified locked support
- **THEN** the runner can continue tracking with no unexpected sound and no replay of missed haptics when feedback becomes available

### Requirement: Avoid duplicate tactile cues on paired devices

For paired sessions with both tactile outputs enabled, Pacerr SHALL use only the selected output device per cue. Changing iPhone haptic settings SHALL NOT disable standalone Watch haptics or cause a paired run to record twice.

#### Scenario: Both devices are available for one cue

- **WHEN** a paired phone and Watch are both enabled and an event qualifies for automatic haptics
- **THEN** only the selected device emits the tactile cue
