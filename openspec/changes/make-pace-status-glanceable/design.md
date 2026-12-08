## Context

Pacerr already calculates a smoothed, signed distance gap against the chosen pace target. The live UI currently relies on that sign and a red or green background. GPS visibility and recovery are distinct from how Pacerr presents a valid gap.

## Goals / Non-Goals

- **Goals:** Keep the existing large signed gap, add an explicit qualitative label, and prevent noisy changes near zero.
- **Non-goals:** Change GPS acceptance or smoothing, infer instantaneous running speed, introduce a coaching algorithm, or add audio, haptics, or lock-screen UI.

## Decisions

- **Status describes progress against the target, not current speed.** Use Ahead, On target, and Behind; the runner can still inspect the signed number. Text and the VoiceOver value carry the same status. Color is redundant: ahead can retain green, behind red, and on target uses a calm neutral treatment distinct from unavailable by wording and the presence of a value.
- **Keep the tolerance in physical distance.** As an initial design choice, enter Ahead at +5 m and Behind at -5 m; an existing Ahead or Behind status returns to On target once within 3 m of zero on that side. A valid sample reaching the opposite entry threshold can transition directly. Keep these thresholds together and deterministic, and review them during real-run evaluation. The displayed numeric gap still uses the existing conversion and rounding; changing units must not change the status or underlying comparison.
- **Keep display state out of tracking math.** Classify the smoothed gap at the presentation boundary; reset qualitative state when starting a new run or losing usable feedback. On reacquisition, classify the next available gap without carrying the old status through the interruption. This does not reset the pace comparison.
- **Keep feedback glanceable at larger text sizes.** Use a simple text hierarchy with room to reflow. Make the current label and signed gap available through VoiceOver, without posting repeat spoken announcements on every update.

## Risks / Trade-offs

On target now means within a small tolerance, not exactly zero; the number still shows the signed distance. Too wide a band can obscure useful deviations. Verify boundary cases deterministically and review stability and response in a short run.
