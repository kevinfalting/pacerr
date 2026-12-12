## Context

The run screen currently ends tracking directly from its End Run button. The completed view begins with “Run complete” and shows average and target in separate rows, requiring the runner to compare them.

## Goals / Non-Goals

- Make End Run visible, accessible, and easy to activate intentionally, without allowing an incidental activation to stop tracking.
- Put the overall result ahead of the supporting numbers, with the existing summary retained.
- Do not introduce pause/resume, audio cues, new GPS behavior, or persistence.

## Decisions

1. Use an accessible confirmation with distinct Keep Running and End Run actions rather than requiring a long press, a swipe, or two taps in the same location. Tapping the first End Run only presents confirmation. Tracking keeps going while it is visible, and dismissal is equivalent to Keep Running. Only the affirmative action finalizes the same run, once.
2. Compare the completed run's already-computed average to its original target in a common underlying rate, accounting for the opposite numeric directions of pace and speed. Faster meets the target; an equal result is on target; slower is below target. Show a directional difference in the chosen display format for a faster or slower result. Use enough precision to make a nonzero displayed difference meaningful without classifying the result using rounded labels. Changing format updates the displayed difference and detail rows, not the underlying comparison or outcome.
3. When average pace cannot be measured, lead with “Target comparison unavailable” or equivalent, not a win or loss. The summary still shows elapsed time, recorded distance, the target, and the unavailable average. Expose outcome as text and in accessibility reading order ahead of supporting stats.

## Risks / Trade-offs

- Confirmation adds an action when the runner is tired. Keep the entry and confirmation controls plainly labeled and easy to operate with one hand and VoiceOver.
- Strict comparison can surface small differences. Treat an equal result as on target and keep the interface from showing a misleading zero difference for a classified faster or slower result.
