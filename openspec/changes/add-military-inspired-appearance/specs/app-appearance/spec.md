## Purpose

Let runners personalize Pacerr with optional original running- and service-inspired visuals without changing how it paces a run.

## ADDED Requirements

### Requirement: Choose an optional appearance

Pacerr SHALL offer an Appearance picker in its existing Settings with Default, Air Force, Army, Coast Guard, Marine Corps, Navy, Space Force, Track Night, Trailhead, and Retro Stopwatch. It SHALL preview each option without changing the installed icon. Selecting an option SHALL apply and persist that device's in-app appearance. Default SHALL restore the standard appearance.

#### Scenario: First launch or upgrade without an appearance choice

- **WHEN** a user opens Pacerr without a saved appearance
- **THEN** Pacerr uses the default appearance and primary icon

#### Scenario: Preview and apply a theme

- **WHEN** the user previews a running or service theme
- **THEN** Pacerr shows its colors and icon without changing the current selection
- **AND** explicitly selecting it immediately applies it and restores it after relaunch

#### Scenario: Return to Default

- **WHEN** the user selects Default
- **THEN** standard Pacerr visuals return and persist across relaunch

### Requirement: Choose a Home Screen icon independently

Where supported, Pacerr SHALL offer the primary icon, each bundled alternate icon, and an explicit Match Theme option. A fixed icon choice SHALL persist independently of the theme. Match Theme SHALL request the theme's icon, or the primary icon for Default. If the request fails, Pacerr SHALL preserve the in-app theme, report that the icon did not change, and offer retry when supported.

#### Scenario: Pair a service icon with the default theme

- **WHEN** the user chooses the Air Force icon and switches the in-app theme to Default
- **THEN** the standard interface appears and the Air Force icon remains, including after relaunch

#### Scenario: Let the icon follow the theme

- **WHEN** the user explicitly chooses Match Theme and changes to Trailhead
- **THEN** Pacerr requests the bundled Trailhead icon
- **AND** selecting Default while this option is enabled requests the primary icon

#### Scenario: iOS does not change the icon

- **WHEN** iOS rejects or cannot apply an icon request
- **THEN** the chosen in-app theme remains selected and Pacerr reports that the icon did not change

### Requirement: Keep high contrast independent and free

Pacerr SHALL offer a free High Contrast control independent of the theme and icon and SHALL honor the system Increase Contrast setting. High contrast SHALL preserve configured ahead and behind colors and improve readability through contrast treatments and non-color cues. Resetting all appearance choices SHALL restore the standard theme, primary icon, and default app contrast setting without changing the system setting or runner's pace-status preferences.

#### Scenario: Use high contrast with any theme

- **WHEN** the runner enables app or system high contrast and selects a different theme
- **THEN** the live pace remains legible with high contrast and the runner's status colors and non-color cues are preserved
- **AND** the icon does not change unless the runner independently chose Match Theme

#### Scenario: Reset appearance without resetting pace preferences

- **WHEN** the runner resets all appearance choices
- **THEN** Pacerr restores the standard theme and app contrast setting and requests the primary icon
- **AND** the runner's pace-status preferences and the system contrast setting are unchanged

### Requirement: Keep themes original and pacing cues unchanged

All themes SHALL use original Pacerr artwork without official military seals, insignia, emblems, or presentation implying endorsement. Themes SHALL preserve the active pacing display's meaning, configured status colors, non-color status cues, accessibility, and normal run behavior.

#### Scenario: Change appearance during an active run

- **WHEN** the runner changes appearance in Settings mid-run
- **THEN** only presentation changes, without resetting the run, timer, target, distance, or pace comparison

#### Scenario: Read the active pace in any theme

- **WHEN** the runner uses a theme in light or dark appearance, with large text or without relying on color
- **THEN** pace status, GPS state, and controls remain distinguishable with their usual meanings
