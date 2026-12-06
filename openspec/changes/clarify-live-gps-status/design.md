## Context

The archived warm-GPS change already defines setup readiness, background tracking in active runs, and precise-location recovery. These rules stay in place. The gap is how Pacerr communicates the availability of live pace when the run is already underway.

## Goals / Non-Goals

**Goals:** Distinguish initial acquisition from interruption and permission blocks; make stale live pace impossible to mistake for a current reading.

**Non-goals:** Change the pace math, existing GPS quality thresholds, permissions policy, warm-up lifetime, or the styling of an available pace reading.

## Decisions

- Show GPS readiness separately from availability of a measured pace: the readiness indicator reflects a fresh accepted fix; live pace requires an accepted in-run segment. A fresh fix alone can mean the app is still acquiring or reacquiring pace.
- Derive the visible pace-availability state from the run tracker. If access is present, use whether the run has ever produced feedback and whether it currently has a usable segment. A permissions limitation takes precedence. Keep the copy meaningful without color and expose the same state to assistive technology.
- On expiry or loss under the existing policy, hide live pace without waiting for the next location callback. Preserve time, recorded distance and the original pace comparison baseline. On return from background, use a current state rather than replaying stale metrics. Continue to use existing segment acceptance rules and do not fill missing distance with estimated travel.

## Risks / Trade-offs

- Separate readiness and pace labels can seem inconsistent → name the distinction wherever there is a fresh fix but no current pace segment.
- Interruption tests can be flaky if driven by real GPS → use controlled time and fixes for coverage, then spot-check lock and foreground behavior on a device.
