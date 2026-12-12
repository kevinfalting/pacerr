## Purpose
Let runners practice holding a target pace without receiving continuous feedback, while preserving safe and usable run controls.

## ADDED Requirements

### Requirement: Explicit drill setup
Pacer SHALL leave normal pacing unchanged unless the runner selects Pace by Feel. Before explicit start, it SHALL show the target and planned measured intervals and let the runner choose a single interval or progress to up to three.

#### Scenario: Select a first drill
- **WHEN** a runner selects one measured lap or short route segment
- **THEN** Pacer presents the target and interval plan without starting the run or adjusting the runner's target

### Requirement: Blind segments preserve essential controls
During each blind segment Pacer SHALL hide live precise pace, live time and distance gaps, and derived live comparison metrics from its supported UI, accessibility, companion, and cue surfaces. It SHALL keep elapsed time, GPS readiness, critical safety status, and End accessible. Siri queries and Lock Screen or Dynamic Island surfaces SHALL follow the same policy where available.

#### Scenario: No directional cues during a blind segment
- **WHEN** the runner falls below target with voice, sound, or haptics enabled
- **THEN** neither device issues a directional cue or exposes the live comparison, while the runner can still check elapsed time and end the attempt

#### Scenario: Siri and glanceable surfaces honor blindness
- **WHEN** the runner asks Siri for the live gap or checks a supported Lock Screen or Dynamic Island view during a blind segment
- **THEN** Pacer withholds the live comparison and continues presenting permitted run status

### Requirement: Measured boundary results
Pacer SHALL reveal a completed interval's actual versus target time and signed deviation at the boundary and in results only when the boundary is verified by measured lap marks or reliable route checkpoints. Unverified intervals SHALL be labeled without a fabricated comparison.

#### Scenario: Record a valid crossing
- **WHEN** a verified measured boundary is reached
- **THEN** Pacer shows how early, late, or on target the completed interval was without exposing the next interval's live metrics

#### Scenario: GPS is stale at a checkpoint
- **WHEN** available observations cannot establish a trustworthy crossing
- **THEN** run controls remain available and the interval is shown as unverified if it cannot be recovered

### Requirement: Runner-controlled reveal and end
Pacer SHALL let the runner deliberately reveal live metrics or end at any time. A revealed attempt SHALL remain practice and not be compared as a fully blind attempt; ending early SHALL NOT mark unfinished intervals complete.

#### Scenario: Reveal before the boundary
- **WHEN** the runner chooses to reveal metrics mid-segment
- **THEN** live metrics become available and results clearly distinguish the attempt from fully blind attempts

### Requirement: Standalone Watch practice
On supported Apple Watch hardware, Pacer SHALL allow the runner to start, manage, and finish Pace by Feel with an eligible measurement source without a nearby phone or internet connection.

#### Scenario: Run with only Apple Watch
- **WHEN** the runner starts a supported drill on Apple Watch and leaves their phone behind
- **THEN** the watch preserves the blind feedback policy and reports verified boundary comparisons locally
