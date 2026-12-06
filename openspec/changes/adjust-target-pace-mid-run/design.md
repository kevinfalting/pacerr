## Context

The setup wheel determines a single target today. The active run already distinguishes elapsed time from the comparison clock, which begins at the first fix of the first accepted distance segment. Changing the rate must not change that clock or the GPS acceptance rules.

## Goals / Non-Goals

**Goals:** Make it quick to adjust the target during a run; apply confirmed changes immediately; keep the numeric gap continuous, and explain the targets used afterward.

**Non-Goals:** Changing the default target for future runs, pausing, recalculating measured statistics, audio cues, persistence, or cloud sync.

## Decisions

- **Direct active-run entry.** Start by making the displayed target actionable and opening a compact version of the existing rate editor with the current format and units. Review whether an inline control is faster without hurting accidental-input protection. Settings may offer another route, but is not required to edit the target.
- **Confirmation, not browsing, changes the target.** Scrolling previews a candidate. Confirming commits a valid selectable rate once; dismissing leaves it unchanged. No confirmation step should block elapsed time, location tracking, or end-of-run handling.
- **Use a timestamped target schedule.** Store the starting rate and each committed change in one rate representation and the same time basis used for gap calculation. Accumulate expected distance piecewise over the existing comparison window; split a sample interval at a target-change boundary when necessary. Continue using existing measurement/filter behavior. Do not recompute past target distance at the latest rate, zero the current gap, or reset smoothing.
- **Keep both targets clear in results.** For a changed run, identify the starting target, subsequent targets, and time into the run at which each took effect. Actual stats are unaffected. Any comparison using the starting target alone must be labeled as such, not presented as the result against the changing plan. Unchanged runs retain their current presentation.
- **Leave future defaults alone.** Reopening the app or starting another run still uses the prior setup preset. Unit changes only reformat the stored schedule.

## Risks / Trade-offs

- Editing a target while running can be distracting. Test the entry and dismissal paths with VoiceOver and large text, and keep End Run distinct.
- GPS fixes can arrive late. Use the pace comparison's timestamp basis and existing eligibility rules so a late callback never re-prices a previously committed interval.
- Faster pace is a smaller time-per-distance value but a larger distance-per-time value. Use semantic labels and test both directions in both formats.
