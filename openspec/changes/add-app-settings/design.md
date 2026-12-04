# Design

## Context

`ContentView` switches between setup, active run, and summary. Setup’s rate editor controls the saved `RateSelection`; the active run shows feet and miles, and the summary uses the rate format captured at start. `RunTracker` owns timing, distance, pace gap, and the actual target for the run.

## Goals / Non-Goals

**Goals:** A shared entry point and preference store; units apply on selection; preserve a run’s data and calibration.

**Non-goals:** Retargeting an active run, changing the GPS pipeline, adding run history, or changing time formatting.

## Decisions

- Present Settings from an app-level host without replacing or recreating the tracker or setup draft. Keep the gear in the top-right safe area, with a Settings accessibility label and adequate contrast on both live feedback backgrounds. When Settings is already open, show a close control instead of a second Settings action. No Apply button.
- Keep rate direction and the existing allowed unit combinations; expose separate mi/km total-distance and ft/m feedback-gap choices. Existing users keep their saved rate preferences and prior miles/feet displays on upgrade. New installs follow the existing measurement-system default for rate and use km/m when the device preference is metric, otherwise mi/ft.
- Convert only at the display boundary for active and completed runs. Derive rate labels from the run's actual rate, not from a next-run wheel value, and make any coarse display rounding explicit with sufficient precision to avoid suggesting the runner was retargeted. For gap displays, determine ahead/behind from the rendered signed number so displayed zero means on target in either unit. Do not feed rounded gap or rate text back into tracking.
- Preserve the existing setup rules: the wheel’s selected value is the next run’s effective target, and format round trips do not drift. Keep unavailable average or GPS-waiting states visible; switching units does not fabricate a reading.
- Persist locally on change. A display edit in the summary only changes presentation; returning to setup uses the same updated preference.

## Risks / Trade-offs

The live screen’s high-contrast layout is more important than matching the exact toolbar implementation elsewhere. Verify the action does not obscure the timer, large gap, or End Run at large text sizes. Distinguish Pacerr’s gear from the separate system location-permission shortcut.
