## Why

Green and red need not be the only way to distinguish running ahead and behind. Let runners choose colors they can distinguish and prefer without changing what the pace feedback means.

## What Changes

- Add separately selectable Ahead and Behind colors in the existing Settings, with a small curated palette, labeled preview, and Reset to Default.
- Apply and retain changes immediately, including during a run.
- Keep On target and unavailable pace visually neutral and distinct in text. Preserve the signed gap, accessible status, GPS behavior, and run state.
- Keep the chosen pace colors independent of any decorative Appearance theme.

## Capabilities

### New Capabilities
- `pace-status-colors`: Preview, choose, and reset accessible live pace colors.

### Modified Capabilities
- None.

## Impact

- Existing Settings, persisted display preferences, and active-run presentation. No GPS, pacing math, storage sync, or audio changes.
- Coordinate implementation with the status-label and neutral-state proposals (#6 and #8). In particular, land #6 first or together so the fixed red/green requirement is retired before using user-selected colors. This proposal is independently reviewable.
