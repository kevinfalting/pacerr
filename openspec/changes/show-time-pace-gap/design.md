## Goals / Non-Goals

**Goals:** One glanceable number with two selectable ways of showing the same signed gap. Minimal setup and no interruption to a live run.

**Non-goals:** Showing both as competing headline metrics, equating the result with predicted finish time, recalculating previous splits, exposing absolute stop-watch drift, or changing audio and haptic distance thresholds.

## Decisions

- **One display, chosen in Settings.** Add Pace Gap: Distance or Time in the existing gear, accessible during the run. Keep Distance as default and preserve its existing feet/meters preference if the runner switches back. The primary layout, pacing state and accessibility cues stay consistent.
- **Convert the existing gap, not a new GPS estimate.** Equivalent time gap is the current signed measured distance gap divided by the current target speed, using canonical units. Positive means ahead, negative behind. At an 8:00/mi target, 30 ft ahead is about 2.73 seconds ahead. Use localized duration formatting and avoid showing a misleading signed zero: zero may display as On target; a nonzero gap below display precision can be labeled as less than one second where appropriate.
- **No rewrite when retargeting.** Under #11, the underlying gap still accrues against the target history and does not jump simply because the target changes. Its equivalent in seconds may legitimately change because the conversion now uses a different target. Do not describe the number as a finish prediction or a historical checkpoint comparison. Other comparison modes retain their existing behavior until their contracts define a time gap.
- **GPS health and pace cues remain separate.** Keep #6 pace labels and #8 stale-data behavior. Show the same unavailable state without a numeric gap when the data is stale. #21, #35, and #37 cues still use the underlying physical distance thresholds and do not fire when the display changes.
- **Watch applicability:** A single optional time value also fits the standalone Watch live view. Reuse the shared formatting logic and keep a compact on-watch selector available without the phone when #19 is implemented. Use native controls on each device; the calculation is platform-neutral.
