# Design

## Context

`RunTracker` currently enables Core Location at the start of a run and stops it at the end. `RunLocationQuality` already filters for recent fixes with reported horizontal accuracy of 30 m or better. Reuse that quality policy for readiness. Core Location reports an estimated location and accuracy, not a direct satellite strength reading.

## Goals / Non-Goals

**Goals:** Reduce time to the first usable in-run fix, expose readiness before and between runs, preserve continuously tracked runs and their summaries, and limit battery and privacy costs.

**Non-goals:** Guarantee an instant fix, show satellite signal strength, collect a warm-up route, change pace calculations or units, or extend background location outside an active run.

## Decisions

### Separate idle preparation from run recording

Use three location lifecycle modes: off, foreground preparation, and active run. Begin preparation automatically on foreground entry when precise location is already authorized. On End Run, finalize the summary and switch to foreground preparation without a stop/start gap in the location service where practical. Start Run switches the same service to active mode without waiting indefinitely for readiness. Starting a new run resets elapsed time, distance, and smoothing. Discard pre-start coordinates for recording; the first usable location at or after Start Run becomes the new run's baseline, not a segment from a warm-up coordinate. Only subsequent eligible segments count.

### Bound foreground preparation

Use a 120-second initial foreground readiness window after launch/foreground entry, End Run, or explicit refresh. Moving between the summary and setup does not reset the window. Stop requests when the non-running app moves out of the active foreground or when the window expires; do not auto-restart in a loop while idle. Expose an accessible retry when idle. The 120-second value is a proposed starting point, not a guarantee; verify battery cost and readiness on an iPhone before release. 
### Keep active-run tracking independent of the screen

While a run is active, leaving the app or locking the phone must not pause GPS, distance, elapsed time, or pace calculations. Continue processing accepted fixes while backgrounded, rather than waiting for the run screen to become visible. Enable background location only in active-run mode; on End Run disable it even if the app transitions to foreground preparation without stopping the location service. Verify continuity on a physical iPhone by switching apps and running with the device locked, then checking for actual distance and pace progress during each interval, not just a timer that catches up. Force-quit recovery is outside this proposal.

### State what the app actually knows

Use accessible text and an icon at the top: `GPS ready`, `Finding GPS`, `GPS idle`, `Location access needed`, or `Precise Location off` as appropriate. Announce meaningful transitions rather than every update. A stale, rejected, or approximate-only fix cannot light the ready state; readiness expires as the accepted fix ages, even if no updates arrive. While active, use the same underlying quality state for the indicator and for showing versus withholding the pace gap. Neither color nor apparent signal bars alone communicates readiness.

### Make permission context explicit

Use existing When In Use access; do not request Always. On first launch without authorization, show the preflight explanation and let a deliberate readiness action or Start Run request permission, consistent with [Apple's authorization guidance](https://developer.apple.com/documentation/corelocation/requesting-authorization-to-use-location-services). If permissions are denied, restricted, or approximate-only, explain why readiness is unavailable and offer the appropriate settings path without repeated prompts. Update onboarding, location usage descriptions, and store-facing copy where needed so readers understand preparation may continue while Pacerr is open, even after recording stops. Keep preparation data in memory only and never transmit or include it in a run summary.

## Validation and trade-offs

Use [Core Location's standard location service](https://developer.apple.com/documentation/corelocation/cllocationmanager) to receive fixes and distinguish foreground preparation from active-run background updates. Verify with deterministic mocked fixes in tests, a Simulator lifecycle smoke test, and an iPhone comparison of time from Start Run to the first accepted in-run fix on cold versus already-ready starts. Simulator is useful for lifecycle checks but does not establish real hardware latency or battery performance. Warm-up cannot guarantee a fix in poor conditions.
