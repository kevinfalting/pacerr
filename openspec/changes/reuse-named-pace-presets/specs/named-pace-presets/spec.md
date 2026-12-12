## Purpose

Let runners reuse familiar pacing targets without reentering them.

## ADDED Requirements

### Requirement: Manage reusable named pacing targets

Pacerr SHALL let users save valid setup targets under distinguishable nonempty names, rename them, or remove them. Presets SHALL use stable identity and canonical rate values stored locally and available offline across relaunches.

#### Scenario: Save and reopen a preset offline

- **WHEN** a user saves a valid target with a new name and reopens Pacerr offline
- **THEN** the named preset is available with the same underlying rate

#### Scenario: Rename or delete a preset already applied

- **WHEN** a user renames or deletes a preset that was previously applied to setup
- **THEN** the setup target remains unchanged
- **AND** rename preserves the saved rate and removal affects only that preset

### Requirement: Apply a preset without affecting an active run

Pacerr SHALL preview and apply a preset as an ordinary next-run target using existing rate format, validity, and rounding rules. It SHALL NOT start or modify an active run. Editing the setup target or changing units SHALL NOT change any saved preset.

#### Scenario: Preview an approximate target

- **WHEN** the selected rate format requires rounding the saved target to a supported value
- **THEN** Pacerr identifies the rounded target before applying
- **AND** the stored preset remains at its original rate

#### Scenario: A preset has no valid representation

- **WHEN** a preset has no valid selectable representation in the current format
- **THEN** Pacerr explains why it cannot be applied and leaves the setup target unchanged

#### Scenario: Apply and adjust before a run

- **WHEN** a user applies a preset and later turns the setup wheel
- **THEN** ordinary setup reflects the new edit but the preset remains unchanged
- **AND** no run starts without the usual explicit action
