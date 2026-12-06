## Purpose

Give runners optional pacing cues on Apple Watch without requiring Pacerr audio or keeping the screen in view.

## ADDED Requirements

### Requirement: Configure independent Watch pacing haptics

Pacerr SHALL offer a persistent Watch haptics toggle, Off by default and independent of tones or spoken cues. Watch-owned runs SHALL allow adjusting shared Ahead and Behind cue boundaries and previewing labeled haptics without a phone. Applying settings SHALL NOT reset a run or itself trigger an automatic cue.

#### Scenario: Enable only haptics

- **WHEN** the runner enables Watch haptics and leaves Pacerr audio off
- **THEN** qualifying cues can tap the wrist without playing a Pacerr tone or spoken instruction

#### Scenario: Preview directional cues

- **WHEN** the runner previews Ahead or Behind on supported hardware
- **THEN** Pacerr plays the corresponding distinct native cue or identifies an explicitly selected non-directional fallback
- **AND** previews do not change pacing state or schedule an automatic cue

### Requirement: Deliver at most one fresh wrist cue

Pacerr SHALL use the same enabled boundaries and rearm rules as audio cues and play at most one wrist cue per qualifying event. It SHALL withhold automatic cues when feedback is stale, unavailable, or not from an active run. It SHALL NOT replay missed events or let playback limitations alter or interrupt tracking.

#### Scenario: Use the Apple Watch without the phone

- **WHEN** a runner crosses an enabled boundary with fresh pace during a Watch-owned run with no phone nearby
- **THEN** the Watch emits the cue where the system permits, including during a supported wrist-down workout
- **AND** the timer, measurements, and on-screen pacing continue normally

#### Scenario: A paired Watch reconnects

- **WHEN** a phone-owned run is mirrored to a paired Watch and events were missed, expired, or delivered twice
- **THEN** the Watch does not replay missed or expired cues or emit a duplicate
- **AND** the phone remains the only recorder for that run

#### Scenario: Wrist output is unavailable

- **WHEN** system settings or background policy prevent timely wrist output
- **THEN** Pacerr does not queue a later tap, bypass that setting, or stop tracking
