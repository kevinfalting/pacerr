## Goals / Non-Goals

Rehearse a progression without babysitting the watch or losing accrued progress. Only support contiguous, distance-based segments here. Time-triggered intervals, reusable plans, finish-time forecasting, manual track laps, ghost comparison, and retroactive analysis are separate features.

## Decisions

- **Opt into a plan.** Each segment has a positive distance and a supported, positive target rate. Show the ordered distances, targets, and total before start. Preserve distance and target as numeric values, not localized labels. Use existing unit conversion and validation, and do not change ordinary fixed-target setup. A validated plan is frozen at Start for this release.
- **Distinguish the active target from benchmark position.** The active segment target changes at cumulative *measured distance* boundaries. The projected plan position is the integral of the planned rates at elapsed comparison time, using the existing pace comparison origin at the start of the first accepted in-run distance segment. Ahead/Behind is measured distance minus that planned position. An early or late boundary never resets distance, comparison time, or previously accrued gap. Do not reprice prior intervals at the newly active target. #11's forward-only manual target editing remains available for ordinary fixed-target runs; editing a frozen split plan mid-run is out of scope.
- **Trust accepted measurements only.** Keep the timer running and withhold unavailable pace or gap rather than inventing distance or times. If an accepted update moves past multiple thresholds, show the current segment without claiming precise boundary timestamps or replaying missed segment cues. When measured distance reaches the final boundary, mark the plan complete and keep the underlying run active until deliberate End Run. If planned time runs out before the runner reaches the last boundary, the reference stops at the planned total and the current target remains visible.
- **Keep the Watch simple.** Start with native controls and clear labels. Authoring a multi-segment plan can stay on the phone; any scoped Watch playback must accept a plan already available locally and pace without connectivity or the iPhone. Avoid coupling numerical fixtures to Apple persistence or UI types so Android can reuse the contract.
- **Keep packaging separate.** This is a candidate for Pro, not a requirement to buy anything or a dependency on purchase APIs. Existing single-target pacing remains unchanged.

## Acceptance Checks

Use a two-mile fixture: 1 mile at 10:00/mi, then 1 mile at 8:00/mi. At comparison minute 14 the plan expects 1.5 miles. If actual distance is 1.6 miles, the gap is +0.1 mile and the active target is 8:00/mi. Verify the same arithmetic in metric display, with late and early transitions, and after missing fixes. Verify that reaching 2 miles does not end the run.
