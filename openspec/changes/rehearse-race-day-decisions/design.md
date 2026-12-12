## Goals / Non-Goals

**Goals:** Let a runner rehearse decisions like holding back at the start, easing effort at the planned point of a climb, or committing to a finish. Support the usual local route while keeping the core pacing screen unchanged.

**Non-goals:** Route matching, hill simulation, performance predictions, turn-by-turn directions, automatic GPX or elevation import, and asserting that rehearsal results predict race-day performance. Elevation-adjusted split planning can be considered separately.

## Decisions

- **Use the existing split plan.** Attach optional short notes to strictly ordered cumulative distances within the plan, including the start or finish if useful. The pacing segments still determine target changes. Notes do not mutate the target, add turns, pause tracking, or auto-finish the run. Use manual entry from personal knowledge or permitted course information; the app does not collect or retrieve race data.
- **Show the race plan honestly.** Preview the total, segment targets, distances, and notes. A note about an upcoming climb describes a race-day decision, not a detected incline on the practice route. Visually distinguish planned context from measured practice metrics.
- **Keep cue delivery simple.** Use one brief, optional checkpoint note in an existing secondary surface, never a stack of popups or new mandatory controls. When valid measurement skips multiple checkpoints, omit the earlier prompts rather than replaying them in a burst. Use only accepted cumulative distance and do not guess crossing times across a gap. A note at start can be visible in the preview; no location data is required for it.
- **Review execution, not terrain.** Show planned and measured times at comparable checkpoints and label unreached or uncertain ones. Compare elapsed time from the planned-splits comparison origin, not raw timestamps from a different course. Preserve the usual run summary outside the optional review.
- **Apple-native, portable plan.** Use native iPhone plan editing and compact Watch presentation. A previously loaded rehearsal should work on Watch without the phone or network. Store checkpoint distances and notes independently of Apple UI frameworks so Android can implement the same plan behavior. Do not require platform cloud sync or include coordinates in the rehearsal plan.
