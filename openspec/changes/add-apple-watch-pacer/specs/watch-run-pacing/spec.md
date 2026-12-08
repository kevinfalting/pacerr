## Purpose

Let runners use the core Pacerr outdoor pacing experience on Apple Watch without needing their iPhone nearby.

## ADDED Requirements

### Requirement: Start a pace run from Apple Watch

Pacerr SHALL provide a native Watch app distributed with the iPhone app and able to run independently. A runner SHALL be able to set or reuse a valid target and start an authorized outdoor run on the watch without an active connection to iPhone or the internet. The app SHALL explain when missing authorization prevents a pace run.

#### Scenario: Start with the iPhone out of reach

- **WHEN** the runner has the required watch permissions and starts an outdoor run from setup with the phone unreachable
- **THEN** the Watch starts one local run with its selected target without launching a phone recording

#### Scenario: Permissions prevent starting

- **WHEN** the watch lacks required authorization
- **THEN** Pacerr explains how to recover and does not display pace as ready or silently start tracking on the phone

### Requirement: Show live pace and gap at a glance

During a Watch run, Pacerr SHALL show current pace when available, elapsed time, and a prominent signed target gap in the selected units. It SHALL use the same comparison rules as iPhone, distinguish Ahead, On target, and Behind without relying on color, and replace unavailable or stale pace with a neutral status.

#### Scenario: Check a measurable gap

- **WHEN** fresh Watch measurements produce a positive or negative gap
- **THEN** the Watch shows its signed magnitude and matching state without requiring color, in the selected gap unit

#### Scenario: GPS is waiting or interrupted

- **WHEN** a usable Watch measurement has not arrived or the live reading expires
- **THEN** the Watch shows an unavailable state instead of stale pace, retains accrued progress, and resumes feedback when eligible readings return

### Requirement: Continue an authorized Watch run off screen

While an authorized Watch run is active, Pacerr SHALL continue elapsed time and the measurement and comparison permitted by watchOS even when the wrist is lowered or the app is not frontmost. Pacerr SHALL NOT record run points outside the active session or invent measurements when interrupted.

#### Scenario: Lower the wrist and return to the app

- **WHEN** the runner lowers their wrist or switches to the watch face, moves with usable location fixes, and returns to Pacerr
- **THEN** the same run reflects progress made while it was not frontmost without a reset or duplicate run

#### Scenario: The system interrupts an active workout

- **WHEN** watchOS reports an interruption that stops the session
- **THEN** Pacerr reports that the session was interrupted without displaying missing measurements as recorded progress or claiming an uninterrupted finish

### Requirement: Finish and review the run on the watch

Pacerr SHALL provide accessible finish controls and an explicit confirmation. On confirmation it SHALL end Watch recording once and offer a summary with recorded distance, elapsed time, average when measurable, and the target. Finishing SHALL NOT automatically export a workout or route to Apple Health.

#### Scenario: Finish while the iPhone is unavailable

- **WHEN** a runner confirms End Run on the watch with the iPhone unreachable
- **THEN** recording ends and the summary shows the actual results on the same watch without requiring an iPhone, account, or network
- **AND** missing measurements are marked unavailable, not fabricated or exported
