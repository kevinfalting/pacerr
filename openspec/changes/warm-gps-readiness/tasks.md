# Tasks

## 1. Location lifecycle and data boundaries

- [ ] 1.1 Add explicit off, foreground preparation, and active-run location states. Verify authorized launch, foreground return, timeout, explicit refresh, End Run, and permission changes. Verify that an idle timeout cannot stop a run started just before expiry and that summary-to-setup navigation does not extend the window.
- [ ] 1.2 Reuse Core Location initialization between preparation and run recording. Verify pre-start locations never add to run distance, elapsed time, smoothing, or the summary.
- [ ] 1.3 Cover stale, inaccurate, approximate, and acceptable locations with deterministic tests. Verify a runner with precise location access can start while the app is still searching.
- [ ] 1.4 Anchor live pace and summary average to the first fix of the first accepted distance segment. Keep elapsed time anchored to Start Run. Test an on-target cold start, delayed and batched fixes, a rejected segment interval, a later GPS interruption, ending without an accepted segment, and resetting for the next run.

## 2. Readiness and disclosure

- [ ] 2.1 Show the accessible top indicator on setup, active-run, and summary screens. Test Ready, Searching, Idle, and permission states with VoiceOver and without relying on color. Verify the neutral waiting state through the warm-start handoff and reacquisition, and that the first numeric gap uses the current selected unit.
- [ ] 2.2 Request an undecided When In Use decision at startup and gate Start Run on Precise Location and Location Services. Verify the pending prompt, grant, denial, restriction, approximate access, device-wide services off, Settings recovery, and permission changes during preparation and an active run. Keep app navigation available and align onboarding, usage descriptions, and store copy.

## 3. Verification

- [ ] 3.1 Extend the Simulator smoke test for readiness-before-start and end-to-summary-to-next-run; verify zero pre-start run distance and that the summary uses the selected distance unit.
- [ ] 3.2 Compare cold and already-ready Starts on an iPhone, recording time to the first accepted in-run fix and checking idle-window battery behavior. Report device/environment and limitations rather than promising fixed startup latency.
- [ ] 3.3 Manual physical-iPhone check by the requester. Switch apps during a run and repeat with the phone locked. Include a cold start locked before its first accepted segment. Use timestamped diagnostic milestones without coordinates to confirm segment acceptance, distance advancement, and pace availability occurred before unlocking or returning to Pacerr. Verify the same run survives the transition and that background location updates stop outside a run.
