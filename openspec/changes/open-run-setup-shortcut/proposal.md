## Why

Runners who already use iPhone shortcuts may want a quick way into Pacerr from a button or a voice phrase. Pacerr already restores the usual target, so the proposal should prove that the shortcut adds value without adding another setup flow or starting GPS tracking accidentally.

## What Changes

- Offer one built-in App Shortcut to open run setup with the same remembered target and unit preferences as normal launch.
- Make it callable from Shortcuts and Siri with a predictable phrase, and assignable by the runner to a supported Action button or Home Screen workflow.
- Keep Start Run an explicit in-app action and preserve any current run or visible completed results.

## Capabilities

### New Capabilities
- `run-setup-shortcut`: System entry point into the existing Pacerr setup flow.

### Modified Capabilities
- None.

## Impact

- iOS App Intents registration and safe foreground navigation. No new account, setting, shortcut setup UI, server, or AI service.
- No target editing by automation, GPS or Health behavior changes, route sharing, or changes to the iOS minimum.
