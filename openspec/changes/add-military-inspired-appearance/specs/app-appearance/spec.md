## Purpose

Let runners personalize Pacerr with optional original service-inspired visuals without changing how it paces a run.

## ADDED Requirements

### Requirement: Choose a service-inspired appearance

Pacerr SHALL offer an Appearance picker in its existing Settings with Default, Air Force, Army, Coast Guard, Marine Corps, Navy, and Space Force. It SHALL preview each option without changing the installed icon. Selecting an option SHALL apply and persist that device's in-app appearance. Default SHALL restore the standard appearance.

#### Scenario: First launch or upgrade without an appearance choice

- **WHEN** a user opens Pacerr without a saved appearance
- **THEN** Pacerr uses the default appearance and primary icon

#### Scenario: Preview and apply a branch theme

- **WHEN** the user previews a branch option
- **THEN** Pacerr shows its colors and icon without changing the current selection
- **AND** explicitly selecting it immediately applies it and restores it after relaunch

#### Scenario: Return to Default

- **WHEN** the user selects Default
- **THEN** standard Pacerr visuals return and persist across relaunch

### Requirement: Match the Home Screen icon where supported

On explicit appearance selection, Pacerr SHALL request the bundled icon matching that appearance via iOS, including the primary icon for Default. If not supported or the request fails, Pacerr SHALL keep the chosen in-app appearance, explain that the Home Screen icon did not change, and make retry available if supported.

#### Scenario: Apply an alternate icon or return to the primary icon

- **WHEN** iOS accepts the icon request for a branch theme or Default
- **THEN** the Home Screen shows the matching Pacerr icon

#### Scenario: iOS does not change the icon

- **WHEN** iOS cannot apply the matching icon
- **THEN** the chosen in-app appearance remains selected and Pacerr reports that the icon has not changed

### Requirement: Keep themes original and pacing cues unchanged

Service-inspired options SHALL use original Pacerr artwork without official military seals, insignia, emblems, or presentation implying endorsement. Themes SHALL preserve the active pacing display's meaning, configured status colors, non-color status cues, accessibility, and normal run behavior.

#### Scenario: Change appearance during an active run

- **WHEN** the runner changes appearance in Settings mid-run
- **THEN** the app changes only its appearance and icon preference, without resetting the run, timer, target, distance, or pace comparison

#### Scenario: Read the active pace in any theme

- **WHEN** the runner uses a theme in light or dark appearance, with large text or without relying on color
- **THEN** pace status, GPS state, and controls remain distinguishable with their usual meanings
