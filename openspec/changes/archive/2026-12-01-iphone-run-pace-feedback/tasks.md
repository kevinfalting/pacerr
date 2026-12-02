# Tasks

## 1. iOS App Foundation

- [x] 1.1 Create the native iOS app project and source structure, and verify it builds and launches in the iOS Simulator.
- [x] 1.2 Configure app identity, location usage descriptions, and active-run background location capability, and verify the app requests location access with a clear purpose before a run.

## 2. Pace Setup and Run Lifecycle

- [x] 2.1 Build target pace entry and validation, and verify a valid pace is retained for a new run while invalid input cannot start a run.
- [x] 2.2 Implement run start and end flow with elapsed-time tracking and phone-based location updates, and verify location updates stop when a run ends.
- [x] 2.3 Handle denied permission, unavailable location, and poor-quality GPS samples, and verify the app communicates when reliable feedback cannot be calculated.
- [x] 2.4 Build the completed-run summary and exit flow with distance, elapsed time, average pace, and target pace, and verify ending a run stops tracking, presents those stats, and allows return to the main view.

## 3. Pace Gap and Live Display

- [x] 3.1 Implement a unit-explicit pace-gap calculation from target pace, elapsed time, and measured distance, and verify positive, negative, and zero results with focused tests.
- [x] 3.2 Filter invalid GPS samples and smooth the displayed distance gap, and verify simulated noisy samples do not cause abrupt display jumps while sustained pace changes are reflected promptly.
- [x] 3.3 Build the live run screen with one large signed feet value and ahead/behind color states, and verify positive and zero are green, negative is red, and the signed value remains understandable without color.

## 4. App Store Readiness

- [x] 4.1 Add privacy and location-use disclosures required by the app flow, and verify the app's permission prompts and settings accurately describe active-run location use.
- [x] 4.2 Prepare app icon, launch experience, and store metadata for the iPhone MVP, and verify the release build has no placeholder assets or descriptions.
- [x] 4.3 Run an end-to-end outdoor run validation on a physical iPhone, and verify pace setup, continuous GPS feedback, feet sign, color changes, background behavior, run termination, and post-run summary and exit flow.
