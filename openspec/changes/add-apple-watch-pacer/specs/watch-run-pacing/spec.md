## Purpose

Let runners use the core Pacerr outdoor pacing experience on Apple Watch without needing their iPhone nearby. When both devices are available, let runners view the same live run on either device.

## ADDED Requirements

### Requirement: Prepare GPS before and between Watch runs

With precise access, Pacerr SHALL prepare GPS in the foreground before a Watch run and after a foreground finish. The Watch SHALL report searching, ready, idle, or access limitations without relying on color. Ready requires a fresh fix that meets run location-quality rules. Idle requests SHALL stop on backgrounding, loss of precise access, or bounded timeout. Pacerr SHALL offer a refresh after the idle timeout.

#### Scenario: Warm up away from iPhone

- **WHEN** the runner opens Watch setup with precise access and the iPhone unreachable
- **THEN** the Watch begins preparation automatically, shows searching, and reports ready once it has an eligible fix

#### Scenario: Prepare again after finishing in the foreground

- **WHEN** the runner finishes a Watch run in the foreground with precise access
- **THEN** GPS preparation stays active for the next run and subsequent fixes do not affect the finished summary

#### Scenario: Stop idle preparation and expire readiness

- **WHEN** an idle Watch leaves the foreground, loses precise access, or reaches the idle timeout
- **THEN** idle location requests stop, a stale or unauthorized fix is never reported as ready, and the runner can refresh after timeout while authorized and in the foreground

### Requirement: Keep Watch warm-up separate from run measurements

Pacerr SHALL allow Start Run with precise access while GPS is still searching. The Watch SHALL exclude preparation samples, time, and movement from recordings and mirrored metrics. The first eligible fix captured at or after Start Run SHALL establish the initial baseline.

#### Scenario: Start while searching

- **WHEN** a runner with precise access taps Start Run before GPS is ready
- **THEN** elapsed time starts at zero and pace feedback remains unavailable until the first accepted run segment

#### Scenario: Move before starting

- **WHEN** the runner moves during GPS preparation and then taps Start Run
- **THEN** distance starts at zero and pre-start movement contributes no recorded distance or pace feedback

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

### Requirement: View the same live run on paired devices

When only one paired device is recording, Pacerr SHALL let the runner open the companion app to see that run's current pace and signed gap when available, target, elapsed time, and run status. The device that started the run SHALL retain recording and finish control. Viewing the run on the companion SHALL start no additional recording.

#### Scenario: View an iPhone run on Apple Watch

- **WHEN** the runner starts a run on iPhone and opens Pacerr on the connected Watch
- **THEN** the Watch shows the iPhone run from current iPhone measurements, with the iPhone as the sole recorder

#### Scenario: View an Apple Watch run on iPhone

- **WHEN** the runner starts a run on Apple Watch and opens Pacerr on the connected iPhone
- **THEN** the iPhone shows the Watch run from current Watch measurements, with the Watch as the sole recorder

### Requirement: Reflect connection and run status on the companion

The recording device SHALL continue its run when the companion disconnects. The companion SHALL mark mirroring unavailable when updates become stale and SHALL resume a live view only after receiving the recorder's current active state. The companion SHALL clear the live view when the recorder reports completion or interruption.

#### Scenario: Disconnect and reconnect during a run

- **WHEN** the companion loses its connection and its last update expires
- **THEN** the companion shows an unavailable state while the original recording continues
- **AND** after reconnecting it shows live values only once it receives the recorder's current active state

#### Scenario: The run ends before reconnection

- **WHEN** the recorder ends the run while the companion is disconnected and the pair reconnects
- **THEN** the companion clears the live view without resuming the finished run

#### Scenario: Both devices recorded independently while disconnected

- **WHEN** both devices started their own runs while disconnected and the pair reconnects
- **THEN** both devices preserve their own recordings without merging them or replacing either live view
