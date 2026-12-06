## Purpose

Fund Pacerr through an optional one-time upgrade without limiting basic pacing or taking control of the runner's data.

## ADDED Requirements

### Requirement: Keep the free pacing and data experience complete

The free tier SHALL include core iPhone and Watch pacing and the live finish estimate and required pace when a goal is set. It SHALL NOT gate access to viewing, recovering, deleting, exporting, or restoring the runner's own history on a purchase. Pacerr SHALL NOT display an upgrade prompt during an active run.

#### Scenario: Run and review results without buying Pro

- **WHEN** a runner without Pro starts a supported free run, checks a finish projection, and later reviews or exports that run
- **THEN** those features remain available without an upgrade prompt or a purchase account

#### Scenario: Lose access to a Pro feature

- **WHEN** a runner's Pro entitlement is revoked or unavailable
- **THEN** their saved runs remain viewable, exportable, and restorable, and any active run is not interrupted by billing

### Requirement: Sell and restore Pro as a single purchase

Pacerr SHALL offer Pro only as an optional one-time, non-consumable native purchase for a disclosed set of available features. It SHALL verify entitlement before unlocking them and provide a way to restore eligible purchases without a Pacerr account. It SHALL NOT require a subscription or a second charge for restoration.

#### Scenario: An eligible purchase is restored

- **WHEN** a runner uses Restore Purchases and StoreKit verifies an entitled purchase
- **THEN** supported Pro features unlock without a duplicate purchase

#### Scenario: Checkout is pending or cancelled

- **WHEN** a purchase is pending, cancelled, or cannot be verified
- **THEN** Pacerr does not claim completion or debit the runner itself and the free features remain available

#### Scenario: An entitled runner goes offline

- **WHEN** a device with a locally verified valid entitlement loses its network connection
- **THEN** Pro features that don't require a network remain usable without a forced refresh or connection to a Pacerr server

### Requirement: Keep payments separate from running data

Pacerr SHALL NOT require a Pacerr account, introduce advertising or analytics, or transmit run data, routes, or paid-feature usage to a developer service as part of purchasing, restoring, or using Pro.

#### Scenario: Restore Pro with saved runs on the device

- **WHEN** a runner with private run history restores a purchase
- **THEN** purchase verification does not read, upload, or alter that run history
