## Goals / Non-Goals

Make the active run legible at a glance outside the iPhone app. Do not start, pause, finish, or alter a run from the Live Activity, or mirror a Watch-owned run as part of this proposal.

## Decisions

- The tracker owns state. Send presentation snapshots from Pacerr through local ActivityKit updates, using the same selected units, signed gap, availability, and readable non-color cues as the in-app display. The extension does not start GPS, collect location, or poll. Include only an opaque navigation identifier, timing information, and presentation metrics; no routes, coordinates, Health data, or history. No push token or backend.
- Show the signed gap and elapsed timer on the Lock Screen and expanded Dynamic Island. Compact and minimal views can show the best fitting status without shrinking text illegibly. Use a system-rendered time view anchored to confirmed run state. Never extrapolate pace or distance. If a training pause mode is implemented separately, freeze the Live Activity timer during a confirmed pause and re-anchor on resume; do not add controls here.
- Bound snapshot freshness by the underlying pace data lifetime, not by the last time a packet happened to arrive. Set ActivityKit's stale date and use its stale presentation to withhold expired gaps. If freshness or session continuity is uncertain, show “Open Pacerr for current pace” rather than a plausible old value. End the Live Activity when the run ends; reconcile orphan activities after relaunch and avoid opening an unrelated run from an expired item.
- Honor system authorization and user removal; optionally expose a Pacerr setting for whether to show live pacing outside the app. A tap opens the exact run subject to the system's normal unlocking behavior. No alert banners, prompts, new sensors, or continued background execution for the sake of this surface.

## Verification

Prototype local updates on a physical iPhone with the app backgrounded, screen locked, and fresh and deliberately withheld GPS measurements. Check Lock Screen and Dynamic Island behavior, elapsed time across backgrounding, stale-date enforcement after updates stop, completion/removal, system disablement, and VoiceOver. Measure real update behavior rather than promising refresh at every GPS point. If the device cannot reliably suppress stale values, ship status/timer only rather than a misleading live gap. Verify a non-Dynamic-Island device or equivalent presentation too.

## References

- [Apple: Displaying live data with Live Activities](https://developer.apple.com/documentation/activitykit/displaying-live-data-with-live-activities)
- [Apple: Creating custom views for Live Activities](https://developer.apple.com/documentation/ActivityKit/creating-custom-views-for-live-activities)
