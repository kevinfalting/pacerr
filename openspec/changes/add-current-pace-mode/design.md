## Context

Pacerr's run tracker currently requires a target at start and uses the target to finalize a summary. A GPS-ready fix is not the same as a usable rate estimate. Existing target math must not change.

## Goals / Non-Goals

Keep the current target run exactly as familiar as it is today, and make the target-free run as simple as a big pace number. Do not add mid-run mode changes, new permissions, paid gating, history storage, or wearable UI.

## Decisions

1. Represent the run intent explicitly (`target(rate)` vs. `currentPace`). Do not use a hidden default target or interpret an absent target as no active run. Preserve the target editor's stored value and the runner's rate format. Keep the selector on setup, distinct from the existing Pace/Speed unit choice.
2. Reuse accepted GPS segments and their sample timestamps. Estimate recent speed from summed distance divided by summed duration across a bounded trailing sample window, then format as pace or speed. Start tuning with roughly ten seconds of recent data and verify responsiveness and stability on-device. Expire estimates when fresh usable samples stop; clear at a tracking discontinuity rather than adding phantom distance or carrying a stale rate into recovery. Keep the whole-run average calculation separate.
3. Use a neutral primary display with a clear label and a non-numeric waiting or recovery state as appropriate. Let the normal elapsed timer, GPS indicator, and end control work in both modes.
4. Keep mode and absence of target explicit at the measurement and summary boundaries. If the history, cue, Watch, or Lock Screen proposals ship separately, consumers of run state must distinguish measured current rate from target gap and avoid inventing a target.

## Risks / Trade-offs

- Short windows jump; long windows lag. Test changes in speed, stopping, GPS loss and recovery with synthetic samples and a real run.
- A conditional summary field or guard can accidentally disable ending a target-free run. Test the result with and without usable distance, and keep the existing target-run smoke path.
