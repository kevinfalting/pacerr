## Context

Pacerr already computes the runner's signed distance gap against the active target. Siri should read a current answer, not query stored workouts or derive a second pace estimate.

## Goals / Non-Goals

Provide useful feedback without a touch where iOS and the runner's Siri settings permit it. This does not start, end, or adjust a run; add proactive audio; grant app permissions; or expose run history.

## Decisions

1. Register a narrow App Intent and App Shortcut with a localized query phrase, for example “How am I doing in Pacerr?” Return a short localized Siri dialog with accessible expanded units. The runner's current gap unit, not the pace target's unit, determines whether the answer uses feet or meters.
2. Read an internally consistent snapshot of the active run and its availability at the time of the request. Recheck freshness even if the last UI refresh was in the foreground. Use the same display rounding and sign as the live screen. Say “On target” for a displayed zero; if the app shows an On target tolerance state with a nonzero displayed gap, both can be true (e.g. “On target, 2 feet ahead”). Never say “zero feet behind.”
3. Use iOS-supported intent execution and authentication behavior for the installed version. The intent does not activate tracking or warm up GPS for its own request. If iOS permits a foreground continuation but the background state cannot be read reliably, tell the runner to open Pacerr to check pace; if iOS blocks invocation entirely, rely on its system guidance and leave the in-app experience unchanged. Neither case should yield a stale pace.
4. Return only the current gap or an availability message. Keep route coordinates, Health data, run identifiers and past results out of Siri responses and intent data. Do not emit an app-owned spoken prompt or sound.

## Verification and trade-offs

Test the registered phrase in a signed iPhone build while actively running (screen locked, moving, music playing), with Siri-on-lock disabled, after GPS data goes stale, after the run ends, and when the app cannot access the active session. Check supported configurations before describing the experience as hands-free. Keep the existing app behavior where system policy or device testing makes a locked-phone answer unreliable.

## References

- [Apple App Intents](https://developer.apple.com/documentation/appintents/appintent)
- [App Shortcuts and Siri phrases](https://developer.apple.com/documentation/appintents/getting-started-with-the-app-intents-framework)
- [Intent authentication policy](https://developer.apple.com/documentation/appintents/appintent/authenticationpolicy)
