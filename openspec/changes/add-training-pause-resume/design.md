## Context

The current feature treats elapsed time and GPS recovery as continuous across a run. Training needs an explicit mode so that ordinary loss of signal is never confused with a runner choosing to stop the clock.

## Decisions

- **Opt in at setup.** Continuous remains the default every time. Training mode remains fixed for that run. Initial support is simple-target runs only; planned splits, ghosts, and live finish projections remain Continuous until their clock semantics explicitly support Training. Use direct, accessible Pause and Resume controls in the run UI; keep End Run distinct and honor its existing finish behavior.
- **Two clocks.** Total elapsed is monotonic time since Start. Training active time is total elapsed minus explicit paused intervals. Use active time for the training timer and pace comparison, retaining the existing pace-origin rule at the first accepted segment. Compute trained average using the existing measurement window with explicit pauses removed, not total elapsed. Keep active periods with unavailable GPS distinct from paused time and use existing location-quality policy.
- **Same run, fresh baseline.** On pause, suspend in-run measurements and hide the gap, including queued pre-resume fixes. On resume, keep the accumulated distance, target, and expected progress. Accept a fresh post-resume baseline and a subsequent usable segment before showing pace again. Elapsed active time resumes immediately and must not use distance between the pre-pause and post-resume fixes. Preserve a break in the recorded route if history (#9) exists; retain actual wall-clock route and GPX sample timestamps (#12), never compressed replacements.
- **Finish without resuming.** Take one final result with unchanged active measurements and show Active time and Total elapsed separately. Continuous summaries retain their existing semantics. A manual pause is an intentional live session state, not interrupted-run recovery (#23); if the underlying session actually terminates unexpectedly, use the applicable recovery behavior rather than infer resumed activity.
- **Native on the wrist.** Adapt controls and workout-session lifecycle to Apple Watch (#19), including phone-free authorized runs. Test on real hardware when wrist-down and when permissions are denied or withdrawn. This proposal governs the recording device only; establish explicit control and reconciliation semantics before enabling peer commands in #20. Keep timing and measurement state portable for Android.

## Risks / Trade-offs

A delayed fix from earlier in the run can arrive after Resume. Test event and sample ordering, multiple pause intervals, and starting or ending before any accepted segment. Avoid starting a recording from an accidental touch or claiming pace is available just because the timer resumed.
