## Why

A quiet map can help a runner glance at their route, but it must never crowd the pace gap or make starting a run slower. The default Pacerr experience stays exactly as simple as it is today.

## What Changes

- Add a Show Run Map toggle in iPhone Settings, off by default and changeable mid-run.
- When on, display a muted, noninteractive basemap and the current run trace behind the existing pace display.
- Keep the run usable if the map service, network, or GPS is unavailable. Do not expose maps on the Lock Screen, Live Activity, or Watch in this change.

## Capabilities

### New Capabilities

- `run-map`: Optionally show a quiet route context during an iPhone run.

### Modified Capabilities

- None. Uses existing Settings and live run data without changing how pacing or route collection works.

## Impact

- SwiftUI, Apple MapKit, and rendering of accepted location samples. No extra location permission, routing, developer server, or dependency on saved run history.
