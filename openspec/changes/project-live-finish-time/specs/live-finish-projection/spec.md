## Purpose

Give runners optional, free live finish feedback without changing their pace target or interrupting their run.

## ADDED Requirements

### Requirement: Set optional finish context independently of pace

Pacerr SHALL allow an optional positive finish distance and optional positive goal duration on a run. It SHALL leave normal pace and speed setup usable without them. Finish context SHALL NOT change the active target implicitly, require a paid entitlement, or auto-end the run.

#### Scenario: Start an ordinary pace run

- **WHEN** a runner starts without a finish distance
- **THEN** Pacerr paces normally without showing a finish projection

#### Scenario: Adjust the target during a distance-goal run

- **WHEN** a runner changes the active pace target while a distance or duration goal is set
- **THEN** the finish distance and any target duration are unchanged

### Requirement: Compute conditional finish time and required pace

Pacerr SHALL project total elapsed finish time using trustworthy remaining distance and a reliable recent positive measured speed. With a goal duration and trustworthy remaining distance, it SHALL show the required rate for the time left. It SHALL use the selected rate format and withhold a value when its inputs are unavailable.

#### Scenario: Project a finish and calculate the required pace

- **WHEN** a runner has a two-mile distance goal and an 18-minute duration goal, has recorded one mile in 10 minutes, and recent speed is reliably six miles per hour
- **THEN** the projected total elapsed time is 20:00 if that pace holds
- **AND** the required pace for the remaining mile is 8:00 per mile in the selected pace format

#### Scenario: Recent pace or distance is not trustworthy

- **WHEN** there is no reliable, current recent speed or no trustworthy remaining distance
- **THEN** Pacerr withholds the corresponding projection rather than substituting a target or stale estimate
- **AND** it only shows required pace while remaining distance and remaining goal time are valid

#### Scenario: Reach the distance goal or pass its deadline

- **WHEN** trusted distance reaches the goal, or goal time passes before it is reached
- **THEN** Pacerr identifies the relevant state and omits a requirement that is no longer applicable
- **AND** the run remains active until explicitly ended

### Requirement: Keep finish feedback accessible and offline

Pacerr SHALL make the optional feedback available without a network or account on the recording device. The native Watch version SHALL provide a concise accessible view without requiring iPhone connectivity or replacing the main signed-gap display.

#### Scenario: Check the finish estimate on a standalone Apple Watch run

- **WHEN** a runner with a finish distance has fresh measurements on Apple Watch while away from their iPhone
- **THEN** the Watch shows the corresponding estimate alongside the core pacing experience without a network dependency
