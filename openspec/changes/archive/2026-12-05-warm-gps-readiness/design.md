# Design

## Context

`RunTracker` currently enables Core Location at the start of a run and stops it at the end. `RunLocationQuality` already filters for recent fixes with reported horizontal accuracy of 30 m or better. Reuse that quality policy for readiness. Core Location reports an estimated location and accuracy, not a direct satellite strength reading.

## Goals / Non-Goals

**Goals:** Make missing location permissions actionable before a run, reduce time to the first usable in-run fix, expose readiness before and between runs, keep initial GPS acquisition from skewing live and average pace, preserve continuous run tracking, and limit battery and privacy costs.

**Non-goals:** Guarantee an instant fix, show satellite signal strength, collect a warm-up route, change pace units or smoothing, or extend background location outside an active run.

## Decisions

### Separate idle preparation from run recording

Use three location lifecycle modes: off, foreground preparation, and active run. Begin preparation automatically on foreground entry when precise location is already authorized. On End Run, finalize the summary and switch to foreground preparation without a stop/start gap in the location service where practical. Once the startup permission check confirms Location Services, authorization, and full accuracy, Start Run switches the same service to active mode even if GPS is still searching. Starting a new run resets elapsed time, distance, and smoothing. Discard pre-start coordinates for recording; the first usable location at or after Start Run becomes the new run's baseline, not a segment from a warm-up coordinate. Only subsequent eligible segments count.

### Start the pace clock when GPS can measure progress

Keep the visible timer and summary elapsed time anchored to Start Run. The pace clock starts at the timestamp of the earlier fix in the first accepted distance segment, so both the time and the distance of that segment count. Commit the pace start only when that segment is accepted. Calculate the first pace gap through the segment’s ending fix so callback latency does not affect the first reading. Apply the same freshness, accuracy, and segment checks to incoming fixes in foreground and background, including batched callbacks. Judge continuity by the interval between sample timestamps. A readiness expiry timer hides feedback and retains the latest accepted fix as a candidate baseline. An eligible incoming fix can complete that segment only if the sample interval is valid. After an invalid interval, start a new baseline with the eligible fix. Use the same pace clock for the live gap and summary average. When no usable segment exists, keep the gap and average pace unavailable. Reset the pace clock for the next run and retain its start through later GPS interruptions.

### Bound foreground preparation

Use a 120-second initial foreground readiness window after launch/foreground entry, End Run, or explicit refresh. Moving between the summary and setup does not reset the window. A pending preparation timeout checks that the app is still in preparation before stopping location, so it cannot interrupt a run that has since started. Stop requests when the non-running app moves out of the active foreground or when the window expires; do not auto-restart in a loop while idle. Expose an accessible retry when idle. The 120-second value is a proposed starting point, not a guarantee; verify battery cost and readiness on an iPhone before release.

### Keep active-run tracking independent of the screen

While an authorized run has precise location access, leaving the app or locking the phone must not pause GPS, distance, elapsed time, or pace calculations. Continue processing accepted fixes while backgrounded, rather than waiting for the run screen to become visible. Enable background location only in active-run mode; on End Run disable it even if the app transitions to foreground preparation without stopping the location service. Verify processing on a physical iPhone with timestamped diagnostic events for segment acceptance, distance advancement, and pace availability emitted before unlock or foreground return. Use a Debug build without an attached debugger for the locked-screen run. During device testing, keep a bounded local log of mode, permission, scene, and protected-data transitions plus run and segment milestones. Exclude coordinates and route data. Make the file writable after the first device unlock, exclude it from backups, and retrieve it over a paired device connection after the test. Release builds omit diagnostic file logging. Force-quit recovery is outside this proposal.

### State what the app actually knows

Use accessible text and an icon at the top: `GPS ready`, `Finding GPS`, `GPS idle`, `Location access needed`, or `Precise Location off` as appropriate. Announce meaningful transitions rather than every update. A stale, rejected, or approximate-only fix cannot light the ready state; readiness expires as the accepted fix ages, even if no updates arrive. A single fresh, eligible fix can make the indicator ready. With precise access, the primary display shows a neutral `Waiting for pace` state until it has an eligible in-run segment. When permissions block feedback, show `Pace unavailable` with recovery instructions and the iPhone Settings shortcut where available. After feedback becomes unavailable, require another eligible segment before restoring the signed gap in the current gap unit. Text communicates readiness and pace availability alongside color.

### Check location permission at startup

On startup, check device Location Services, authorization, and full accuracy. When Location Services are on and authorization is undecided, automatically show the system When In Use prompt once the app is active in the foreground. Explain why precise location is needed in the permission purpose string. Keep Start Run disabled while the check or prompt is pending. A precise grant enables Start Run and begins foreground preparation. A later tap begins the run at zero. Recheck eligibility when the app returns to the foreground and when location access changes. Use the existing When In Use authorization level. [Apple’s location authorization guidance](https://developer.apple.com/documentation/corelocation/requesting-authorization-to-use-location-services)

If the initial foreground check finds existing denial, show a dismissible, in-app reminder with an Open iPhone Settings button. Present it once per launch, so returning from Settings does not reopen it. If the runner denies the first system prompt, show the setup guidance immediately and the reminder on the next launch. When access is denied or approximate, explain how to enable access and Precise Location. Use the public app Settings link from the notice. If Location Services are disabled device-wide, provide the steps to the Location Services screen. If access is restricted, explain the restriction and provide recovery guidance where applicable. Setup, Pacerr Settings, and other navigation remain available. [Apple’s app Settings link documentation](https://developer.apple.com/documentation/uikit/uiapplication/opensettingsurlstring)

If access is lost or reduced during preparation, stop location requests. If it happens during a run, stop location requests and withhold pace while keeping elapsed time, distance already recorded, and End Run available. On restoration, resume tracking with a fresh in-run baseline, preserving any established pace clock and excluding segments across the authorization interruption. Align onboarding and store copy with foreground preparation and active-run background tracking. Keep preparation data in memory and out of run summaries.

## Validation and trade-offs

Use [Core Location's standard location service](https://developer.apple.com/documentation/corelocation/cllocationmanager) to receive fixes and distinguish foreground preparation from active-run background updates. Verify with deterministic mocked fixes in tests, a Simulator lifecycle smoke test, and an iPhone comparison of time from Start Run to the first accepted in-run fix on cold versus already-ready starts. Simulator is useful for lifecycle checks but does not establish real hardware latency or battery performance. Warm-up cannot guarantee a fix in poor conditions.
