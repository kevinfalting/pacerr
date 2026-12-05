# Proposal

## Why

Pacerr’s rate controls live in run setup, and some units are fixed in the active run and summary. Runners should be able to change how Pacerr displays measurements wherever they are, including mid-run, without losing their place or changing their goal by accident.

## What Changes

- Add an accessible Settings gear in the same top-right position on run setup, the active run, and the run summary. It opens one Settings page and returns to the current screen.
- Move pace/speed format and rate unit controls into Settings; keep the target-value wheels on run setup.
- Put total-distance and pace-gap display units in Settings. Apply valid changes immediately and remember them across launches.
- Changing how a run is displayed does not restart it, change its actual target, or recalculate recorded measurements from rounded text.

## Capabilities

### New Capabilities

- `app-settings`: App-wide access to persistent, live display preferences.

### Modified Capabilities

- `run-pace-feedback`: Render live feedback and completed-run stats in the current units while preserving the target of the run.

## Impact

Run setup, active run, summary, and preference storage. No GPS lifecycle, pause/resume, or watch changes.
