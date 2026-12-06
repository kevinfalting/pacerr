## Why

During a run, checking the phone for pace can interrupt the runner. Siri can offer the same feedback on request without adding an automatic audio cue.

## What Changes

- Add one named App Shortcut for asking how the active Pacerr run is doing.
- Speak the current pace gap and direction in the runner's gap units when a fresh reading is available; otherwise distinguish no active run from unavailable pace.
- Validate locked-phone use on a signed physical device before claiming hands-free support.

## Capabilities

### New Capabilities

- `siri-live-pace-query`: Read-only voice access to the active run's current pace feedback.

### Modified Capabilities

- None.

## Impact

- iOS App Intents registration, localized phrases/dialog, and a read-only snapshot of current pacing state. No additional app account, integration service, settings toggle, or change to the iOS minimum.
- Independent of setup shortcut #14 and voice target adjustment. Use the same pace availability and presentation as the running screen, including #6 and #8 behavior if implemented.
