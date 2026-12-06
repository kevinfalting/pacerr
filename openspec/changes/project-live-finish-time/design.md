## Goals / Non-Goals

**Goals:** Answer “when would I finish at this pace?” and “what pace do I need from here?” in the middle of the same run. Keep both optional and easy to read.

**Non-goals:** Predicting terrain, future effort, or performance; editing a target; requiring a goal to start; enforcing, scoring, or ending a run at a goal distance; projecting from an imported track or split plan.

## Decisions

- Keep the finish distance and target duration separate from the active target rate. #22 may explicitly supply both values when the runner applies its helper; ordinary setup can omit them. A subsequent change to the active pacing target (#11) must not rewrite the finish distance or goal duration.
- Use canonical metres and monotonic elapsed seconds from explicit Start. With trustworthy progress, compute remaining distance as goal distance minus accepted cumulative distance (floored at zero). With a reliable recent positive measured speed, projected total elapsed time is elapsed seconds plus remaining metres divided by recent speed. Label it as conditional on current pace, not a promise or the time remaining. A required speed is remaining metres divided by the remaining goal seconds; pace is the inverse converted to time per selected distance. The configured pacing target is neither a substitute for fresh measured speed nor an input to required pace.
- Gate projected time on the existing live availability and GPS freshness rules, and enough recent progress to estimate a positive rate. Required pace can exist before a reliable recent pace estimate if the recorded distance is current and trusted; with stale or unavailable distance, hide both rather than presenting old values as live. Use a conservative recent window and test noisy, stationary and missing points; reuse eligible samples and never bridge a known gap.
- When goal distance is measured as reached, stop predicting and say “Distance reached”; tracking keeps going. If goal duration expires before that, show “Goal time passed” instead of an impossible required pace; the finish estimate may remain available. Never display negative remaining time, division by zero, or a fake average.
- Keep the pace gap primary. Phone may show a small optional row, the watch an accessible secondary glance or swipe view. Maintain locale-aware labels and supported pace/speed formats. Keep the math deterministic and platform-neutral so Android can use shared fixtures, while using native interaction patterns.
