## Purpose

Offer a route-free memento of a completed run as an optional extension of saved run history.

## ADDED Requirements

### Requirement: Route-free postcard presentation

Pacer SHALL offer Run Postcard on iPhone saved run details and SHALL derive its abstract pace pattern on-device from coarse relative elapsed-time and pace data only. Pacer SHALL NOT alter the standard start, live-run, or finish flow.

#### Scenario: A runner previews a completed run

- **WHEN** the runner selects Run Postcard on a saved run with a usable pace trajectory
- **THEN** Pacer displays a static abstract representation of the pace pattern without a map or reconstructed route shape
- **AND** offers a short silent animation as an alternative

#### Scenario: Pace coverage is incomplete

- **WHEN** distance or elapsed data is unavailable or too sparse in any part of the run
- **THEN** Pacer shows those intervals as unavailable without inventing pace or connecting across gaps
- **AND** if no usable pattern exists, offers only a neutral static card labeled as unavailable

#### Scenario: A watch-recorded run is saved in iPhone history

- **WHEN** the runner opens a saved Watch-originated run on iPhone
- **THEN** the same postcard action is available without requiring a separate Watch export flow

### Requirement: Accessible postcard preview

Pacer SHALL provide a static preview and a VoiceOver-readable summary of the pace pattern and data gaps. Pace bands and gaps SHALL be distinguishable without relying on color alone. Pacer SHALL NOT automatically play motion when Reduce Motion is enabled.

#### Scenario: Reduce Motion is enabled

- **WHEN** the runner previews a postcard with Reduce Motion enabled
- **THEN** the preview remains still unless animation is explicitly played
- **AND** a static PNG remains available

### Requirement: Private and explicit sharing

Pacer SHALL generate postcard files offline and SHALL present the system share sheet only after the runner previews the exact selected artifact and chooses to share it. Pacer SHALL export a standard PNG or silent H.264 MP4 without an app account, backend, analytics, or automatic upload.

#### Scenario: Sharing from a preview

- **WHEN** the runner selects Share after successful preview
- **THEN** Pacer hands only the selected local artifact to the native share sheet
- **AND** preparation does not require or initiate network access

#### Scenario: A card contains sensitive source information

- **WHEN** a saved run includes a route, precise time, location, workout identifiers, health measurements, or device or user identifiers
- **THEN** the exported content, filename, metadata, and attachments include none of those values or a reconstructed route
- **AND** only the generic filename and technical metadata required for decoding are present

#### Scenario: Preview or sharing is canceled

- **WHEN** the runner cancels preview or dismisses the share sheet without choosing a destination
- **THEN** Pacer sends nothing, leaves the original run untouched, and removes unneeded temporary artifacts
