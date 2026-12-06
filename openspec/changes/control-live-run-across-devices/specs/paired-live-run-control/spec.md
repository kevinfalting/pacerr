## Purpose

Make the same Pacerr run visible and controllable from its paired iPhone and Apple Watch without moving or duplicating the recording.

## ADDED Requirements

### Requirement: Present one active run on both paired devices

When the recording device is reachable, Pacerr SHALL present the same current run on the paired companion with matching measured pace, signed gap, elapsed time, distance, target, and measurement availability. The device that started the run SHALL remain the only recorder and authority for that run.

#### Scenario: Start on iPhone and use the Watch

- **WHEN** the runner starts on iPhone, locks it, and opens Pacerr on a reachable paired Watch
- **THEN** the Watch presents the iPhone run's live metrics without starting another recording

#### Scenario: Start on Watch and use the iPhone

- **WHEN** the runner starts on Watch and opens Pacerr on a reachable paired iPhone
- **THEN** the iPhone presents the Watch run's live metrics without moving the timer or location recording to the phone

### Requirement: Manage the same run from the companion

The companion SHALL offer target edits and a deliberate End Run confirmation when it can control a current run. The recorder SHALL apply accepted edits only from commit time onward and end only once. The companion SHALL indicate success only when owner state confirms the specific action and SHALL NOT replay expired or unconfirmed actions later.

#### Scenario: Change the target from either companion

- **WHEN** a runner applies a valid edit from the connected companion
- **THEN** both devices show the committed target for that same run, with previous measured and expected progress preserved

#### Scenario: End the run from the companion

- **WHEN** a runner confirms End Run on the connected companion
- **THEN** the recorder ends the run once, both views reflect the confirmed finish, and the companion can show that run's measured summary when received

#### Scenario: Lose the reply or receive an old command

- **WHEN** confirmation is lost, repeated, delayed beyond expiry, or addressed to a different run
- **THEN** the companion does not assume success and the recorder does not repeat an accepted action or apply an expired or wrong-run request

### Requirement: Continue on the recorder when disconnected

The recording device SHALL continue a standalone run if the companion disconnects. The companion SHALL identify unavailable or stale feedback, stop offering live controls until current state is known, and reconcile to fresh owner state on return. Pacerr SHALL NOT silently merge two independently started runs.

#### Scenario: Recover the companion view after disconnection

- **WHEN** the companion loses its connection and later reaches the original recorder
- **THEN** the owner has continued normally and the companion refreshes the same run or its confirmed completion
- **AND** a stale gap is not presented as live or acted on while disconnected

#### Scenario: Two independent runs are discovered after reconnecting

- **WHEN** both devices deliberately started separate local runs while disconnected
- **THEN** neither recording is overwritten or merged and ambiguous companion controls stay unavailable
