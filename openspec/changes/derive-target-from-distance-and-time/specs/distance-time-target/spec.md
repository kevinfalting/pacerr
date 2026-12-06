## Purpose

Give runners an optional way to derive Pacerr's normal target from a known distance and duration.

## ADDED Requirements

### Requirement: Derive a target without changing normal setup

Pacerr SHALL offer an optional Distance + Time helper from iPhone run setup without replacing the ordinary pace or speed controls. It SHALL preview the same selectable rate the run would use and update the target only when the runner explicitly applies it. Applying SHALL NOT start a run.

#### Scenario: Convert a distance and time goal

- **WHEN** a runner enters 1.5 miles and 12 minutes with pace displayed per mile
- **THEN** the helper previews 8:00 per mile
- **AND** applying it sets the ordinary run target to 8:00 per mile without starting a run

#### Scenario: Dismiss without applying

- **WHEN** a runner opens the helper and dismisses it without applying
- **THEN** Pacerr preserves the existing target and format

#### Scenario: Run using the applied target

- **WHEN** a runner starts and later reaches the distance or elapsed time used to derive the target
- **THEN** Pacerr keeps pacing the same run until the runner ends it, without a goal countdown or automatic finish

### Requirement: Keep derived targets valid and predictable

The helper SHALL require positive finite distance and duration and reject unsupported rates without changing the target. Valid results SHALL use existing target rounding and limits. The preview SHALL disclose rounding when it changes the derived rate. Unit changes SHALL preserve the physical inputs until the runner edits them.

#### Scenario: Reject an invalid or unsupported rate

- **WHEN** an input is missing or invalid, or the computed rate is outside the supported range or has no selectable equivalent
- **THEN** the helper explains why the result cannot be applied and does not change the existing target

#### Scenario: Preview the rate used after rounding

- **WHEN** the computed rate is valid but falls between selectable values
- **THEN** the helper identifies the rounded target before apply
- **AND** the committed target matches that preview

#### Scenario: Change distance units without editing

- **WHEN** the runner switches units and then returns to the original units without editing
- **THEN** the original inputs and derived target are unchanged
