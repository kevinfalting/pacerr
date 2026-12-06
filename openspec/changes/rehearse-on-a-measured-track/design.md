## Context

Pacerr's GPS pacing uses accepted movement segments, but a track rehearsal can answer a narrower question more reliably: was the runner ahead or behind their plan at the measured lap line?

## Goals / Non-Goals

**Goals:** A quick way to set a known lap distance and timing target, record laps without GPS, and review the actual lap marks. Use a compact native Watch surface with no phone or network needed during the run.

**Non-goals:** Automatic lap detection, lane calibration, GPS correction, projected position between marks, track maps, interval workout authoring, ghost comparison, and military scoring.

## Decisions

- **Separate recording mode.** Select Track Rehearsal before starting; ordinary GPS pacing stays the default. Offer a 400 m suggestion and positive custom length with a unit label. Use the runner's measured lane/lap length and make clear that Pacerr does not verify it. Freeze length and timing target for the session.
- **One clock, explicit marks.** Use monotonic elapsed time from Start. The first lap begins at Start; subsequent ones begin at the preceding accepted mark. Calculate target lap time from the canonical rate and lap length (or derive that rate from a target lap time). At each mark, show actual lap time, per-lap difference, and cumulative time ahead/behind, with explicit labels independent of color. Example: against 2:00 per lap, marks at 1:58 and 4:05 mean first lap 2 seconds ahead, second lap 7 seconds behind, and total 5 seconds behind.
- **No invented distance.** Between marks show elapsed time and the last marked result as such, not current pace or extrapolated distance. Track summary distance means the configured lap length times accepted lap count, not GPS distance. Ending after the last mark retains the elapsed tail separately but does not count an unmarked lap or report a made-up distance.
- **Deliberate input.** Make Mark Lap easy to reach, separate from End Run, and return clear visual/accessibility feedback. Deduplicate a repeated delivery of the same activation and debounce accidental rapid repeats without suppressing the next legitimate lap. Test the control while moving and with VoiceOver. Keep confirmed End Run distinct; it is not an implicit lap mark.
- **Native screens, reusable math.** Use a compact watchOS workout UI, preserving the timing session while backgrounded where watchOS permits, and an accessible iPhone screen. Keep clock/metric calculations and fixture formats independent of Apple UI and storage so Android can reuse the behavior. Use a supported workout runtime for Watch and explain permissions without silently switching to GPS. No automatic workout or route export.

## Verification

Use deterministic timestamp fixtures for marks, duplicates, custom units, and unmarked finish. On a physical Watch, confirm a runner can configure the target, lower the wrist, mark laps, and finish with the phone out of reach.

## Reference

- [Apple: Running workout sessions](https://developer.apple.com/documentation/healthkit/running-workout-sessions)
