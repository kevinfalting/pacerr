## 1. System entry point

- [ ] 1.1 Register one localized foreground App Shortcut and Siri phrase without adding a new Settings screen or changing the iOS minimum.
- [ ] 1.2 Route idle, active-run, and visible-results states safely using the existing setup and permission logic.

## 2. Verification

- [ ] 2.1 Test cold and warm launch, preserved target/units and active runs, repeated invocation, and missing location permission.
- [ ] 2.2 On a compatible iPhone, invoke from Shortcuts and Siri and confirm the runner can assign it to the Action button where supported; compare with normal launch before deciding to ship.
