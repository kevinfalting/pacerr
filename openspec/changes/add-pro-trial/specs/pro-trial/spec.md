## Purpose

Let runners evaluate Pacerr Pro without a subscription, automatic charge, or loss of their run data.

## ADDED Requirements

### Requirement: Start a disclosed, optional trial

Pacerr SHALL offer eligible runners a separate $0 StoreKit trial for 14 elapsed days. Before explicit redemption, it SHALL show the duration, which features end, the localized price of permanent Pro, and that there is no automatic charge. It SHALL NOT start the trial at install or prompt during an active run.

#### Scenario: Redeem when ready

- **WHEN** an eligible runner chooses to start the disclosed trial and StoreKit verifies it
- **THEN** Pro features unlock and Pacerr shows when the trial ends

#### Scenario: Checkout is pending or cancelled

- **WHEN** trial checkout is pending, cancelled, or unverified
- **THEN** Pacerr leaves free features available without starting the trial

### Requirement: Restore the same trial without restarting it

Pacerr SHALL determine trial access from the verified original transaction date and SHALL NOT restart the clock on reinstall or restoration. It SHALL restore any remaining time for the same eligible Apple Account and use locally verified access offline until the same deadline. Permanent verified Pro SHALL take precedence over trial access.

#### Scenario: Restore partway through the trial

- **WHEN** a runner restores a verified trial five days after redeeming it
- **THEN** the cutoff remains anchored to the original redemption date

#### Scenario: Buy permanent Pro before expiry

- **WHEN** the runner makes a separate verified one-time Pro purchase
- **THEN** trial expiry does not remove permanent Pro access

### Requirement: Fall back to free without interrupting a run

After expiry or revocation, Pacerr SHALL return to the free tier for new actions, without initiating a payment. It SHALL let an active run finish and retain access to the runner's history, results, backups, and exports.

#### Scenario: Trial ends during a Pro run

- **WHEN** a runner crosses the deadline during an active session
- **THEN** the session continues and its results remain accessible
- **AND** no subsequent Pro session starts unless a verified entitlement allows it
