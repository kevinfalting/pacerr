## Goals / Non-Goals

**Goals:** One glanceable number by default, with an optional two-value view of the same signed gap. Minimal setup and no interruption to a live run.

**Non-goals:** Promoting both values by default, equating the result with predicted finish time, recalculating previous splits, exposing absolute stop-watch drift, or changing audio and haptic distance thresholds.

## Decisions

- **One value by default; both by choice.** Add Pace Gap: Distance, Time, or Both in the existing gear, accessible during the run. Reveal the prominence setting only for Both: Distance primary, Time primary, or Equal. Use a quieter but legible secondary line for either primary layout; in Equal, give both values matching visual prominence. Label values with distinct units and use one shared pace-state label. Keep Distance-only as the default and preserve the existing feet/meters preference.
- **Convert the existing gap, not a new GPS estimate.** Equivalent time gap is the current signed measured distance gap divided by the current target speed, using canonical units. Positive means ahead, negative behind. At an 8:00/mi target, 30 ft ahead is about 2.73 seconds ahead. Use localized duration formatting and avoid showing a misleading signed zero: zero may display as On target; a nonzero gap below display precision can be labeled as less than one second where appropriate.
- **No rewrite when retargeting.** Under #11, the underlying gap still accrues against the target history and does not jump simply because the target changes. Its equivalent in seconds may legitimately change because the conversion now uses a different target. Do not describe the number as a finish prediction or a historical checkpoint comparison. Other comparison modes retain their existing behavior until their contracts define a time gap.
- **GPS health and pace cues remain separate.** Keep #6 pace labels and #8 stale-data behavior. Show the same unavailable state without a numeric gap when the data is stale. #21, #35, and #37 cues still use the underlying physical distance thresholds and do not fire when the display changes.
- **Watch applicability:** Default to one value. Offer the same choices locally on a standalone Watch, using a compact stacked layout for Both so two numbers remain readable without a phone. Verify the smallest supported Watch and large text without concealing core run controls. Use native controls on each device; the calculation is platform-neutral.
