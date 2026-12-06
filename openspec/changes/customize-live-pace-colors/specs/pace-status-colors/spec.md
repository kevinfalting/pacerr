## Purpose

Let runners choose how color supplements the live ahead and behind status without changing pacing behavior or depending on color for meaning.

## ADDED Requirements

### Requirement: Choose and remember pace colors

Pacerr SHALL offer separately labeled Ahead and Behind color choices in the existing Settings with a named preview and a curated set of valid pairs. Valid selections SHALL take effect immediately and persist on the device. Pacerr SHALL provide a reset to the default green Ahead and red Behind pair.

#### Scenario: Choose a color during a run

- **WHEN** the runner selects a valid Ahead or Behind color from Settings with a run in progress
- **THEN** the selected color applies to that status immediately without changing the run, GPS tracking, target, or numeric gap
- **AND** the preference is restored after relaunch

#### Scenario: Prevent an invalid pair

- **WHEN** an offered swatch would create an indistinguishable pair with the other selected color
- **THEN** the app identifies why the combination cannot be selected without changing the valid existing pair

#### Scenario: Reset only the pace colors

- **WHEN** the runner resets the pace colors
- **THEN** Pacerr restores the default pair without resetting units, appearance, or other preferences

### Requirement: Keep pace feedback readable without color

Pacerr SHALL use the selected colors only for the matching Ahead and Behind states. It SHALL retain visible and accessible status text and the signed gap when available. On target SHALL retain its own label on a neutral treatment. Unavailable pace SHALL use a neutral message without a stale gap. Themes SHALL NOT override the selected pace colors.

#### Scenario: Read in any supported appearance

- **WHEN** a runner uses any valid pair or switches light or dark appearance
- **THEN** status text, numbers, and controls maintain readable contrast
- **AND** the runner can understand the status without distinguishing the colors

#### Scenario: Move from Behind to neutral

- **WHEN** the runner returns On target or pace becomes unavailable
- **THEN** the custom Behind color is no longer applied
- **AND** the display distinguishes an available On target reading from unavailable pace using text

#### Scenario: Switch decorative themes

- **WHEN** a runner changes a decorative Appearance theme after choosing pace colors
- **THEN** the chosen pace colors remain selected and the active display continues using them
