## Goals / Non-Goals

**Goals:** Let a runner use wrist cues alone, alongside their chosen audio, or not at all. Make cues understandable without a glance when supported.

**Non-goals:** iPhone haptics, a new recording on the companion, continuous buzzing, replacing the on-screen gap, custom system privileges, and a decision about Pro.

## Decisions

- **Independent output, shared event.** Default Watch haptics to Off. Keep Ahead and Behind enablement and distances consistent across enabled cue outputs, sharing the same threshold model as #21. Watch settings must be operable without a phone for standalone runs. Unit changes reformat distances without shifting their physical meaning. Treat one fresh qualifying threshold crossing as one event, using a rearm margin, never an independent haptic polling rule.
- **Native cues with previews.** Prototype the native direction-appropriate WatchKit types (such as direction up/down for adjust effort). Label previews by pace state and intended action. Use the narrowest certified behavior on the supported devices; if directions cannot be reliably distinguished, use a clearly labeled non-directional attention cue only as an explicit fallback. Do not promise all system haptics are acoustically silent or simulate a cue by changing Focus or audio routes.
- **One wrist source per run.** A Watch-owned run plays locally. A phone-owned run may offer wrist alerts through the existing paired session if the watch is reachable and permitted to play the cue. Deduplicate by recording identity and event identity, accept only fresh events, and never create a second workout to keep the Watch awake. Drop unavailable, unsupported, duplicate, and expired playback requests; do not queue for later or claim a tap was felt.
- **Respect platform limits.** Apple documents background haptics for an active Watch workout, with the appropriate background capability, not for arbitrary companion sessions. Verify wrist-down delivery on a signed Watch before promising it. Respect system haptic settings, Focus, and audio routing. Apple's WatchKit documentation also cautions that playing haptics can interrupt HealthKit heart-rate collection; test interoperability and do not add heart-rate collection just to support cues.
- **Watch and Android.** This is a Watch-first output, including phone-free operation; the portable domain event contains direction and identity instead of WatchKit types. Future Android hardware can assess distinct patterns separately.

## References

- [Apple: WatchKit haptic playback](https://developer.apple.com/documentation/watchkit/wkinterfacedevice/play(_:))
- [Apple: Running workout sessions](https://developer.apple.com/documentation/healthkit/running-workout-sessions)
- [Apple: Playing haptics](https://developer.apple.com/design/human-interface-guidelines/playing-haptics)
