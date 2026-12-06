## 1. Preferences and permissions

- [ ] 1.1 Add persisted Manual/Automatic and route-sharing controls in Settings; include consent, status, and permission recovery.
- [ ] 1.2 Configure HealthKit for workout and optional route sharing on signed-device builds with accurate purpose text.

## 2. Export and recovery

- [ ] 2.1 Add explicit save to completed results/history and automatic enqueue after eligible local commits; leave existing runs and iCloud imports manual.
- [ ] 2.2 Export the measured workout and optionally its recorded route; handle timer-only runs and permission changes.
- [ ] 2.3 Persist export state and validate safe retries after an interrupted or partial save without duplicate workouts.

## 3. Verification

- [ ] 3.1 Test eligibility, settings, permission gating, repeated taps, partial success, and iCloud-import exclusions with a fake Health store.
- [ ] 3.2 Use a signed iPhone and test workout data, route opt-in, denied/revoked permissions, and retry behavior in Apple Health with synthetic or intentionally recorded test runs.
