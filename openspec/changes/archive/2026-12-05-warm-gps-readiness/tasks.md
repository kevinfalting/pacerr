# Tasks

## 1. Location lifecycle and data boundaries

- [x] 1.1 Add explicit off, foreground preparation, and active-run location states. Verify authorized launch, foreground return, timeout, explicit refresh, End Run, and permission changes. Verify that an idle timeout cannot stop a run started just before expiry and that summary-to-setup navigation does not extend the window.
- [x] 1.2 Reuse Core Location initialization between preparation and run recording. Verify pre-start locations never add to run distance, elapsed time, smoothing, or the summary.
- [x] 1.3 Cover stale, inaccurate, approximate, and acceptable locations with deterministic tests. Verify a runner with precise location access can start while the app is still searching.
- [x] 1.4 Anchor live pace and summary average to the first fix of the first accepted distance segment. Keep elapsed time anchored to Start Run. Test an on-target cold start, delayed and batched fixes, a rejected segment interval, a later GPS interruption, ending without an accepted segment, and resetting for the next run.

## 2. Readiness and disclosure

- [x] 2.1 Show the accessible top indicator on setup, active-run, and summary screens. Verify the text and icons for Ready, Searching, Idle, and permission states without relying on color. Record manual VoiceOver coverage in the verification notes. Verify the neutral waiting state through the warm-start handoff and reacquisition, and that the first numeric gap uses the current selected unit.
- [x] 2.2 Request an undecided When In Use decision at startup and gate Start Run on Precise Location and Location Services. Verify the pending prompt, grant, denial, the dismissible reminder after a denied relaunch, restriction, approximate access, device-wide services off, Settings recovery, and permission changes during preparation and the recovery instructions shown during an active run. Keep app navigation available and align onboarding, usage descriptions, and store copy.

## 3. Verification

- [x] 3.1 Extend the Simulator smoke test for readiness-before-start and end-to-summary-to-next-run; verify zero pre-start run distance and that the summary uses the selected distance unit.
- [x] 3.2 Compare cold and already-ready Starts on an iPhone, recording time to the first accepted in-run fix and checking idle-window battery behavior. Report device/environment and limitations rather than promising fixed startup latency.
- [x] 3.3 Verify on a physical iPhone that an active run advances distance and pace while another app is open and while the phone is locked. Verify the first accepted segment can be processed while locked, that the same run survives foreground return, and that location updates stop in the background outside a run. Record the tested start states and any unverified combination.

## Verification notes

- The iOS 26.5 Simulator covered startup permission grant and denial, navigation with access denied, GPS readiness and timeout, foreground restart and refresh, unit changes, and starting a second run from zero.
- Manual VoiceOver navigation was skipped at the requester's direction. The largest-text Simulator flow passed, including its Settings accessibility audit.
- On the iPhone 15 Pro, the paired Idle and Ready starts reached the first accepted fix in 0.86 and 0.74 seconds. This was one comparison based on Pacerr's readiness states, without resetting the device's GPS receiver. The log showed foreground preparation shutting off in the background after End Run. The updated build also stopped foreground preparation after 120.00 seconds on the iPhone. Battery drain was not measured.
- On the same iPhone, 14 distance-advancing segments were processed in the background before returning to Pacerr. In a separate run started from GPS Ready and locked before the first accepted fix, 10 distance-advancing segments with pace available were processed before protected data became available again. No recorded run combined a start from Idle with locking before the first segment. This combination remains unverified at archive.
- Switching to approximate access during an active run stopped location requests and segment processing. Restoring precise access restarted processing in the same run. The device feedback prompted a dedicated pace-unavailable message and an iPhone Settings shortcut while precision is off.
- For the cold-start and locked-run checks, use a Debug build without an attached debugger. Pacerr records diagnostic events locally in its app container. Reconnect the phone after the tests to copy the bounded log. It includes timestamps, application and protected-data transitions, GPS mode and readiness, run start state, first accepted fix delay, and whether accepted segments advanced distance. It contains no coordinates. Report VoiceOver announcements and other visible behavior separately.
