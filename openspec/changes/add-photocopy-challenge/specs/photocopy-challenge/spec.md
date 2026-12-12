## Purpose

Let a runner practice reproducing a lap's pacing pattern during the same session.

## ADDED Requirements

### Requirement: Optional two-lap challenge
The app SHALL let the runner opt into comparing two laps of the same runner-chosen loop in one session. Before recording the first lap, it SHALL fix the comparison distance, checkpoint fractions, and lap boundary method for both laps. The app SHALL NOT claim that the two laps followed the same geographic route.

#### Scenario: Run without the challenge
- **WHEN** a runner starts an ordinary run without enabling Photocopy
- **THEN** the app preserves its ordinary run interface and behavior

#### Scenario: Choose a boundary method
- **WHEN** a runner sets up Photocopy
- **THEN** the app uses explicit track lap boundaries when selected or marks boundaries at the configured measured distance, and asks the runner to repeat the chosen loop

### Requirement: Comparable segment timings
The app SHALL compare elapsed durations between corresponding equal-distance checkpoints, including lap start and end. It SHALL report signed lap-two-minus-lap-one segment differences and mean absolute segment difference. A faster lap or segment SHALL NOT earn a better result simply by being faster.

#### Scenario: Equal totals, different splits
- **WHEN** one complete lap has segment durations of 58, 62, 61, and 59 seconds and the other has 60, 60, 58, and 62 seconds
- **THEN** the app reports a mean absolute segment difference of 2.5 seconds instead of an exact match

### Requirement: Complete trustworthy coverage
The app SHALL produce a comparison only for two complete laps with matched distance plans and trustworthy observations for every required checkpoint. It SHALL identify why a comparison is unavailable and SHALL NOT fill disallowed observation gaps, extrapolate from lap markers, or score partial coverage.

#### Scenario: Track lap marks but no usable intermediate crossing
- **WHEN** both lap boundaries are marked but a required internal checkpoint has no trustworthy crossing
- **THEN** the app explains that checkpoint coverage is insufficient and shows no comparison result

#### Scenario: Second lap ends early
- **WHEN** the runner ends the session before the second lap is complete
- **THEN** the app displays ordinary run results without a Photocopy result

### Requirement: Offline, private presentation
The app SHALL support the challenge on iPhone and standalone Apple Watch without connectivity or an account. The Watch SHALL present simple in-run progress and a concise result; iPhone SHALL show a detailed accessible breakdown. The feature SHALL NOT require data transmission or additional route storage.

#### Scenario: Run with only a watch
- **WHEN** a runner completes two eligible laps using an offline Apple Watch without an iPhone
- **THEN** the Watch presents the locally computed result without acquiring a network connection
