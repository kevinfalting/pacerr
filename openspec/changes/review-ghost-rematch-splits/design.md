## Goals / Non-Goals

**Goals:** Show how the runner did over comparable stretches of a ghost rematch, accurately and offline. Explain missing comparisons rather than implying a route or GPS accuracy the measurements do not support.

**Non-goals:** Live calculations, route or elevation matching, split planning, predictions, completing an unmatched final fragment, surfacing any coordinates, and deciding product packaging.

## Decisions

- **Use the same measured distance in both runs.** Compare from the beginning of each recorded run's own elapsed clock. Use fixed distance checkpoints (one mile or one kilometer per full split). The result depends on the chosen split length but not on the app's current distance display units. Render both times and the difference in a native, accessible results list; let the runner choose split length explicitly.
- **Invert recorded progress conservatively.** Use the ordered elapsed-time/cumulative-distance samples and continuity flags of the completed run and its frozen versioned ghost. Locate the first supported crossing of each threshold using recorded samples or bounded linear interpolation within one continuous segment. At a plateau use the first represented arrival, not a later sample. Zero elapsed marks an explicit start only; it does not establish measurement coverage across a delayed fix. If a crossing falls in an uncovered interval, do not infer it from a later sample. Both crossings and all intervening coverage must be usable in both runs for the split to be compared.
- **Compare split durations, not just the boundary totals.** For each interval subtract its start crossing time from its end crossing time on each run. Reference duration minus current duration is time gained when positive and time lost when negative. Use explicit Faster, Slower, or Same displayed time labels so rounding and signs remain understandable. A missing interval need not invalidate a later fully supported split, but is never counted as tied or filled with an estimate.
- **Do not extend the reference.** Only list full intervals within both runs' recorded distance. Provide an explanation if an unmatched tail is omitted or no comparable splits exist. Use the reference frozen for this run; do not silently fall back to another reference, the next-run target, or a cached live gap.
- **Keep records local.** Use the same route-free timeline representation on iPhone and future Android; keep the calculation independent of UI, units and storage framework. Show the detailed table on iPhone. On-watch, keep the primary results focused on the existing concise run result; consider a single rematch takeaway later only if it fits phone-free use and can be calculated from data on the watch. Do not require a phone to complete a rematch.

## Example

At one mile, the runner reaches the checkpoint at 8:00 and the ghost at 8:10. At two miles, the runner reaches it at 16:35 and the ghost at 16:30. The first split was 10 seconds faster; the second was 15 seconds slower (8:35 vs. 8:20). The result is not a 5-second difference for the second split.
