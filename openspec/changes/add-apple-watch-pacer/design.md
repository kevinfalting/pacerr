## Context

Pacerr currently runs on iPhone with shared math and formatting, while location handling and UI live in the iPhone target. Apple permits a watchOS target inside the iPhone project, bundled for distribution while able to run independently. Development and App Store submission still need Watch-specific signing, screenshots, and verification.

## Goals / Non-Goals

**Goals:** Offer the core outdoor pacing loop from a GPS-capable Watch, including with the phone out of reach. Keep the run view glanceable and reuse the iPhone pace-gap rules without making the Watch depend on live phone messages.

**Non-Goals:** Mirror a live phone-run, switch recording devices mid-run, synchronize settings or routes in this change, create a new App Store listing, require an always-on display, or add a general fitness dashboard. Audio, Siri editing, mid-run target changes, theme support, route export, and sync can be reviewed separately.

## Decisions

- **Standalone runtime, shared distribution.** Add a single SwiftUI watchOS target, configured for independent operation and packaged with the iPhone target. Give it a companion-linked bundle identifier and its own signing, privacy descriptions, and Watch resources. Select the oldest watchOS version supported by the chosen APIs after a build and device check, without raising the iPhone minimum.
- **One Watch-owned run.** Setup on the Watch exposes target and supported unit choices without requiring the phone. Use large, accessible controls and a Digital Crown-friendly picker. Use watchOS workout/background and location capabilities for authorized outdoor tracking. Share the pacing core and unit rules, not the iPhone UI or an assumption of identical GPS sampling.
- **One useful wrist view.** Prioritize the signed Ahead or Behind gap and elapsed time; show current pace when measurable and the target without crowding the primary view. Green and red can reinforce status, but status text and signs remain sufficient. Show neutral waiting or interruption states instead of stale values.
- **Permissions are not consent to export.** Request only permissions needed for the live Watch feature and explain what they enable. A live system workout session is distinct from explicitly saving an app-authored workout or route to Apple Health. No Pacerr write of a finalized Health workout or route without a separate, explicit save policy. If platform authorization blocks the intended session, explain the blocker rather than silently falling back to phone tracking.
- **Finish from the Watch.** End the session once after confirmation and show measured stats from the same run. Handle a competing workout or session interruption without claiming a completed or fully tracked run if that is not true. Do not start a second Pacerr recording on iPhone. Cross-device history or state transfer remains a separate proposal.

## Watch applicability in future proposals

Every Pacerr feature proposal should record a Watch decision: **Watch at launch**, **adapt for Watch**, **phone only**, or **defer on Watch**, with a short reason. Default toward covering features needed before, during, and immediately after a run on the Watch, without requiring the same UI or copying every setting onto a small screen. For any Watch scope, say what works with the phone unreachable, where necessary choices can be made on the Watch, and what can wait until reconnecting.

| Feature area | Starting point for review |
| --- | --- |
| Core target, GPS status, pace gap, and safe finish | Full standalone Watch behavior in the first slice |
| Mid-run target adjustment, usable feedback, and past results | Strong Watch candidates; review wrist-first controls and standalone behavior in their own scope |
| Route file sharing, bulk management, and detailed appearance or configuration | Prefer phone when it is the better interface; don't make the phone a requirement for the on-watch pacing loop |

Record exceptions explicitly. This review convention doesn't automatically expand any existing proposal into an implementation commitment.

## Risks / Trade-offs

- watchOS controls sampling, background execution, and screen refresh. Validate wrist-down, app-background, permission changes, and recovery on a physical Watch while away from the phone. Do not promise live updates on a dimmed or locked display.
- Supported Watch workout sessions can conflict with another running workout; verify the documented behavior on a device and make user-visible session limitations explicit before release.
- A watchOS build or simulator does not prove Watch GPS, battery behavior, or wrist-down continuity. Include a physical-device gate and verify that the regular iPhone build still stands alone.

## References

- [Apple: Setting up a watchOS project](https://developer.apple.com/documentation/watchos-apps/setting-up-a-watchos-project)
- [Apple: Creating independent watchOS apps](https://developer.apple.com/documentation/watchos-apps/creating-independent-watchos-apps)
- [Apple: Running workout sessions](https://developer.apple.com/documentation/healthkit/running-workout-sessions)
- [Apple: Add watchOS app information](https://developer.apple.com/help/app-store-connect/create-an-app-record/add-watchos-app-information)
