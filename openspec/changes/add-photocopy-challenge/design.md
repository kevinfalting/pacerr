## Context

Photocopy is an optional session-local challenge, not a historical ghost, a fixed target pace exercise, a route verifier, or a speed competition.

## Goals / Non-Goals

- Compare within-lap pacing on the same runner-selected loop while keeping the active run screen simple.
- Run offline, including on Apple Watch without an iPhone.
- Do not require location sharing, route matching, a leaderboard, or automatic track or lane detection.

## Decisions

1. **Lock a comparison plan before lap one.** Use one distance basis and boundary method for both laps. Default to four segments (0%, 25%, 50%, 75%, 100%) of a common declared distance. Track lap markers may delimit laps; they do not by themselves establish intermediate fractions. In measured-distance mode boundaries and internal crossings come from eligible distance samples. Tell the runner to repeat the same loop; never claim spatial equivalence based on distance, time, or endpoints.
2. **Declare eligibility and retain coverage failures.** Require two complete consecutive laps, ordered timestamps, the same plan, and all required segment boundaries. A crossing may be estimated from trustworthy consecutive observations that bracket it under one documented gap/quality policy; don't extrapolate or bridge disallowed gaps, pauses, or discontinuities. If a boundary is missing or unreliable, explain why the result is unavailable and keep ordinary run stats usable. Keep display rounding out of eligibility and scoring.
3. **Measure similarity, not speed.** For each segment, subtract lap one's duration from lap two's. Use mean absolute segment difference in seconds as a concise summary, with zero representing a match and no bonus for faster times. For example, [58, 62, 61, 59] and [60, 60, 58, 62] both total 240 s but differ by 2.5 s per segment on average.
4. **Fit the surfaces.** Keep an optional lap-state cue and short result on Watch; the phone can show paired segment bars and signed per-segment deltas. Keep the comparison math and data portable for Android: declared distance in meters, elapsed times in integer milliseconds, checkpoint fractions and validity, no dependence on Apple map or UI types. Do not require storing any extra route coordinates or transmit any comparison data.

## Risks / Trade-offs

GPS can produce misleading splits on short loops or after signal loss; invalid comparisons should be visibly unavailable rather than approximated. Validate the proposed checkpoint quality policy against recorded and simulated fixes before locking implementation defaults. A consistent comparison does not imply the runner followed the same route.
