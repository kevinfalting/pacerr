## ADDED Requirements

### Requirement: Save source inputs locally at finish
Pacerr SHALL atomically save each ended run in exactly two logical tables keyed by the stable run UUID: GPS observations and timestamped run events. Start and Finish events SHALL carry the run boundaries, and Start SHALL carry the initial target intent. A shared sequence SHALL resolve replay order across tables. Pacerr SHALL NOT create a separate run or summary record. Both tables SHALL work without a network or account. It SHALL NOT persist derived results or inferred segment decisions. Observations SHALL preserve the timestamps, location data, quality metadata, and ordering needed for deterministic replay. Pacerr SHALL exclude observations outside active-run capture, including warm-up and cooldown.

#### Scenario: Finish a run offline without usable GPS
- **WHEN** a runner ends a run offline without enough GPS data to measure distance
- **THEN** the run remains available after app relaunch, with its elapsed time and no available average pace

#### Scenario: Retry a failed save
- **WHEN** the app cannot commit a run at finish
- **THEN** it reports the failure and offers a retry of the same pending inputs
- **AND** retry creates exactly one complete run with the original ID

#### Scenario: Keep observable inputs, not filter decisions
- **WHEN** a GPS observation arrives during the run and the current measurement rules reject it
- **THEN** the stored in-run observations still include it for replay
- **AND** pre-run warm-up and callbacks captured outside the run are excluded

### Requirement: Replay history with the live measurement engine
Pacerr SHALL use the same deterministic measurement engine for live input and historical replay. History SHALL derive distance, pace, route segments, and elapsed-distance progress from the recorded inputs under the current measurement rules. Replay SHALL apply explicit interruptions and distinguish measured segments from gaps without inventing movement.

#### Scenario: Replay with unchanged measurement rules
- **WHEN** the same ordered inputs are measured live and replayed
- **THEN** the measured route and statistics agree under the same rules, including with delayed callbacks or location interruptions

#### Scenario: Reopen a run after a measurement improvement
- **WHEN** the runner reopens history after the measurement engine changes
- **THEN** results use the improved rules on the original inputs and may differ from the previous calculation

### Requirement: Preserve explicit target intent
Pacerr SHALL preserve the initial target, if any, and any supported target changes as ordered events containing the elapsed offset and exact new target. Changes SHALL apply prospectively and SHALL NOT be inferred from GPS or current preferences.

#### Scenario: Review a run with a changed target
- **WHEN** a runner reopens a run with a mid-run target edit
- **THEN** measurement can apply the original target before the edit and the new target afterward
- **AND** the next-run target setting does not replace either value

### Requirement: Revisit and delete private local runs
Pacerr SHALL offer a newest-first History list and empty state. A runner SHALL be able to reopen derived results using current display preferences, and confirm or cancel deletion. Confirmed deletion SHALL remove the run and all associated inputs. Pacerr SHALL NOT automatically transmit stored observations or include coordinates in diagnostics.

#### Scenario: Open History
- **WHEN** the runner opens a populated History list
- **THEN** Pacerr lists completed runs from Finish events in descending timestamp order without loading GPS observations or replaying runs

#### Scenario: Confirm or cancel deletion
- **WHEN** the runner confirms deletion
- **THEN** the selected run and all its inputs are gone after relaunch and other runs are unchanged
- **AND** canceling deletion leaves the run intact

### Requirement: Back up and restore source inputs with a portable file
Pacerr SHALL offer explicit offline export and import of a documented, versioned input format independent of the device database. A backup SHALL preserve identity, timing, GPS observations, targets and control events without persisting calculated results. Pacerr SHALL disclose that the file can contain precise locations and dates.

#### Scenario: Restore on another supported platform
- **WHEN** the runner confirms a valid import on a supported Pacerr device, including Android once available
- **THEN** restored inputs retain their identities and can be replayed locally without upload or Apple Health writes

#### Scenario: Import duplicate, conflicting, or invalid records
- **WHEN** the runner imports an existing ID with identical inputs
- **THEN** the run is not duplicated
- **AND** a same-ID conflict is reported without overwriting the existing run
- **AND** malformed, oversized, or unsupported backups leave existing history unchanged
