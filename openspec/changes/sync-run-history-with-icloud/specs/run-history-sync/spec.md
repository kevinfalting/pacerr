## Purpose

Keep saved runs available offline while letting runners recover and synchronize their completed history privately across devices using the same Apple Account.

## ADDED Requirements

### Requirement: Explicit Private iCloud Sync Consent

Pacerr SHALL keep iCloud history sync off until the user opts in on that device after being informed that enabling sync can upload previously saved and new completed runs, including precise GPS routes when present. It SHALL limit upload to the enabled Apple Account's private CloudKit database and SHALL NOT sync active runs, warm-up fixes, settings, or diagnostics.

#### Scenario: Nothing uploads without consent
- **WHEN** a user saves a run without enabling iCloud sync on the device
- **THEN** the run remains available in local history and no run data is uploaded by the app

#### Scenario: Previously saved history is included after consent
- **WHEN** the user enables sync while signed in with an eligible Apple Account
- **THEN** Pacerr queues eligible completed local runs including their saved routes for that account

### Requirement: Local First Sync and Recovery

Pacerr SHALL save and display completed runs locally without awaiting CloudKit, and SHALL reconcile successfully uploaded runs onto enabled devices using the same Apple Account. It SHALL use persistent run identities to prevent duplicate entries and preserve the complete saved stats and ordered route with quality and segment metadata, or absence of a route.

#### Scenario: An offline finish reaches another phone after reconnecting
- **WHEN** a user finishes and reopens a GPS-tracked run while offline, then reconnects with sync enabled
- **THEN** the locally saved run remains readable throughout and another enabled device on the same account can open one copy with matching stats and the complete saved route after sync succeeds

#### Scenario: A fresh device restores available runs
- **WHEN** a replacement iPhone opts in with the same Apple Account
- **THEN** previously uploaded, non-deleted runs are recovered without requiring an iPhone backup restore, including timer-only runs with no route

#### Scenario: Replayed changes do not duplicate runs
- **WHEN** retries or a reimport deliver the same completed run again
- **THEN** the local history retains one entry for its persistent run identity

### Requirement: Sync Status and Account Boundaries

Pacerr SHALL distinguish locally saved but pending changes from successful sync and from paused or unavailable sync. It SHALL keep local history usable while sync is disabled or unavailable and SHALL isolate previously synced account data, state, and pending operations from a different Apple Account.

#### Scenario: Sync is disabled on one phone
- **WHEN** a user disables sync on one phone
- **THEN** the device stops initiating history transfers and keeps its local history, explains that existing iCloud copies are not erased, and does not change sync on other devices or iOS device backup settings

#### Scenario: iCloud cannot be reached
- **WHEN** connectivity, quota, or iCloud access prevents a transfer
- **THEN** Pacerr reports the pending or unavailable state instead of claiming recovery will already work, and local history remains usable

#### Scenario: Apple Account changes during sync
- **WHEN** the current account signs out or changes
- **THEN** Pacerr stops sync for the prior account and neither uploads its records nor applies its pending cloud results to a new account; the new account requires its own consent

### Requirement: Synced Deletion Does Not Restore Stale Copies

Pacerr SHALL remove a deleted synced run's stats and route payload from private iCloud and propagate its deletion to other enabled devices when sync succeeds. It SHALL retain pending same-account deletions across restarts and prevent stale copies on offline devices from restoring deleted cloud data on rejoin.

#### Scenario: A synced run is deleted offline
- **WHEN** a user deletes a synced run locally with sync enabled but unavailable
- **THEN** it is removed from local history, deletion is pending until synced, and same-account enabled devices remove it after successful reconciliation

#### Scenario: An offline device rejoins with a stale copy
- **WHEN** another device reconnects with an old copy of a run whose synced deletion already succeeded
- **THEN** the deletion wins and the old copy is not re-uploaded
