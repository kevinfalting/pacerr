# Tasks

## 1. Location lifecycle and data boundaries

- [ ] 1.1 Add explicit off, foreground preparation, and active-run location states. Verify authorized launch, foreground return, timeout, explicit refresh, End Run, and permission changes.
- [ ] 1.2 Reuse Core Location initialization between preparation and run recording. Verify pre-start locations never add to run distance, elapsed time, smoothing, or the summary.
- [ ] 1.3 Cover stale, inaccurate, approximate, and acceptable locations with deterministic tests. Verify a runner with permission can start while the app is still searching.

## 2. Readiness and disclosure

- [ ] 2.1 Show the accessible top indicator on setup, active-run, and summary screens. Test Ready, Searching, Idle, and permission states with VoiceOver and without relying on color.
- [ ] 2.2 Keep first-time permissions contextual, verify the restricted and denied flows, and align onboarding, usage descriptions, and store copy with the actual foreground behavior.

## 3. Verification

- [ ] 3.1 Extend the Simulator smoke test for readiness-before-start and end-to-summary-to-next-run; verify zero pre-start run distance.
- [ ] 3.2 Compare cold and already-ready Starts on an iPhone, recording time to the first accepted in-run fix and checking idle-window battery behavior. Report device/environment and limitations rather than promising fixed startup latency.

- [ ] 3.3 On a physical iPhone, start a run, switch apps while moving, then repeat with the phone locked. Verify that accepted GPS fixes keep advancing distance and pace during each interval and that returning to Pacerr preserves the same run. Repeat before Start Run and after End Run to verify that location updates stop in the background when no run is active.
