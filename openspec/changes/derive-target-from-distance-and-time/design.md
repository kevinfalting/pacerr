## Context

Pacerr already offers pace and speed inputs with established selectable rates, rounding, and a single canonical target. The shortcut earns its place only if runners can use it without making common setup slower.

## Decisions

- **Keep it optional.** Start the mockup with a small Distance + Time entry point near the existing target control, opening a compact editor only when chosen. Compare a collapsed helper with a third setup choice in review. Pace/speed formats and launch defaults stay unchanged until the runner explicitly applies a result.
- **Reuse the target pipeline.** Normalize distance and duration to physical units, derive a rate, and reject missing, zero, negative, nonfinite, or out-of-range values. Use Pacerr's existing supported rate bounds and selectable-value rounding. Preview the actual selectable rate the run will use, indicating rounding where it alters the requested goal. Never silently clamp an out-of-range result.
- **Preserve meaning through unit changes.** Store unrounded physical inputs while editing, reformat them on unit changes, and avoid recomputing from rounded labels. Keep the draft separate; Cancel leaves the prior target alone. Apply updates the ordinary target and returns to normal setup; Start is still explicit.
- **Do not create a scheduled workout.** Distance and time do not create a countdown, an endpoint, a pace plan, or an estimate of pass/fail; the existing pacing and completion flow remains intact.

## Review gate

Mock the normal setup plus optional helper, including an invalid entry and a rounded preview. Compare the setup with and without the helper on a small iPhone and a large Dynamic Type size. Proceed only if the preview is easy to understand and normal setup is still uncluttered. Defer Watch presentation until there is a genuinely compact alternative that works with the phone away.
