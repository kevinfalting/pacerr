# Nail the Pace

## Purpose

Provide a private challenge that rewards matching a chosen pace at measured checkpoints and makes the reliability of each result clear.

## ADDED Requirements

### Requirement: Optional pace challenge

The app SHALL offer Nail the Pace as an explicit opt-in outside the default run flow. It SHALL display the target pace and measured checkpoint schedule before start and SHALL preserve that target and configuration for the challenge in progress.

#### Scenario: Start a normal run

- **WHEN** a runner starts without choosing Nail the Pace
- **THEN** the run experience SHALL remain unchanged and show no challenge score controls

#### Scenario: Start a challenge

- **WHEN** a runner explicitly starts Nail the Pace with a target and checkpoint schedule
- **THEN** the app SHALL freeze the target, checkpoints, timing policy, and scoring ruleset for that attempt

### Requirement: Non-canceling split score

The app SHALL calculate each measured split's absolute error from the difference between its actual elapsed time and target time for that split distance. A complete attempt SHALL report the mean absolute split error in seconds to one decimal place, rounding half up. A smaller score SHALL indicate closer pacing.

#### Scenario: Fast finish follows a slow split

- **WHEN** two target 60-second splits take 64 and 56 seconds
- **THEN** the app SHALL show a score of 4.0 seconds, not zero

#### Scenario: Pause during a challenge

- **WHEN** a runner pauses and resumes within a measured split under the initial elapsed-time ruleset
- **THEN** the split's elapsed time SHALL include the pause if the entire split remains measurable

### Requirement: Honest measurement coverage

The app SHALL score only attempts with qualifying observations for every planned split. It SHALL display measured versus planned split counts on results. It SHALL NOT substitute pace estimates or missing measurements or score a split crossing a GPS coverage gap.

#### Scenario: Measurement gap or early stop

- **WHEN** the runner finishes early or an interval lacks qualifying observations
- **THEN** the result SHALL report partial coverage and show any measured split detail without a challenge score

### Requirement: Comparable attempts and ties

Score comparisons SHALL require the same target, checkpoint distances, timing policy, measurement policy, and scoring ruleset. Scores equal at displayed precision SHALL tie. Comparison SHALL NOT imply route or terrain equivalence.

#### Scenario: Compare two scores

- **WHEN** two qualifying attempts have identical comparison settings and the same displayed score
- **THEN** neither attempt SHALL be declared better by using hidden precision

### Requirement: Private offline experience

The challenge SHALL operate offline and keep its attempt data on-device by default. It SHALL NOT use a backend, leaderboard, stake, or official fitness assessment. On a supported standalone watch, challenge setup, start, and review SHALL NOT require a phone.

#### Scenario: Run with watch only

- **WHEN** a runner uses a supported watch offline without their phone
- **THEN** they SHALL be able to start and complete a configured challenge and view the result locally
