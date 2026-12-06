## Purpose

Give runners who use iPhone shortcuts an optional entry point to Pacerr's existing run setup.

## ADDED Requirements

### Requirement: Open run setup from a system shortcut
Pacerr SHALL provide one named foreground action callable from Shortcuts and Siri on supported configurations. With no active run or visible completed results, invoking it SHALL open or foreground the regular setup with the same saved target and display preferences as ordinary launch.

#### Scenario: Open Pacerr from Shortcuts
- **WHEN** a runner invokes the action while Pacerr is closed or backgrounded and has no active run or visible result
- **THEN** Pacerr opens run setup with the same target, units, and location readiness it would use on ordinary launch

#### Scenario: Invoke the Siri phrase
- **WHEN** a runner says a registered phrase on a compatible device with Siri enabled
- **THEN** Siri invokes the same Pacerr action as Shortcuts without needing a separate Pacerr account or AI service

### Requirement: Preserve user control over running and permissions
The action SHALL NOT start, stop, or alter a run, override the location permission flow, or return workout data to Shortcuts or Siri. It SHALL preserve an active run or already visible results without clearing state.

#### Scenario: Open without location access
- **WHEN** the runner invokes the shortcut without the permissions required for a pace run
- **THEN** Pacerr follows its normal setup permission guidance
- **AND** no run begins, no permission is changed by the shortcut, and no points are recorded as a run

#### Scenario: Run repeatedly or during an active run
- **WHEN** the runner invokes the shortcut, including repeatedly, during an active run
- **THEN** Pacerr foregrounds the same run without changing the timer, target, or measured progress or creating a new run

#### Scenario: Reopen a visible result
- **WHEN** the runner invokes the shortcut while a completed run result is still presented
- **THEN** the result remains available and the runner can exit it through the existing controls
