## Context

A finish-time-only score lets faster late running compensate for slower early running. A challenge should instead reward reliably hitting the target throughout the measured session, while treating pauses and missing measurements transparently.

## Goals / Non-Goals

- Make the challenge intelligible in one glance, with native controls and offline operation.
- Keep standard runs and pace feedback unchanged, including when the optional game is not selected.
- Do not rank people, certify course or fitness-test results, or collect participant data for an operator. This proposal does not add sharing or ghosts.

## Decisions

1. Freeze target pace, checkpoint distances, scoring ruleset, and timing policy when the runner starts. Show target and checkpoints in setup. Use one timing basis consistently; for the initial ruleset, elapsed clock time from start (including pauses) is used so pausing cannot improve the score. Live pace updates for ordinary runs need not be disabled globally; challenge scoring never silently adopts a mid-run target edit.
2. Compute each split from recorded timestamps at successive matched distance boundaries, with the start as boundary zero. If a qualifying measurement is unavailable at either boundary, or the interval crosses a measurement gap, mark that split unmeasured. Interpolate within a qualifying continuous sample segment only under the existing documented measurement policy; never bridge a gap, invent an end time, or substitute instantaneous pace. Explicitly captured track laps may provide equivalent trusted boundaries when supported.
3. For measured split i, expected time is target pace multiplied by split distance. Error is the absolute difference between actual and expected time. With complete coverage, display the mean absolute split error rounded to the nearest tenth of a second (half up); lower is better. For example, two target 60 s splits completed in 64 s and 56 s produce a 4.0 s score, not zero. Incomplete runs only show coverage and valid measured splits, not a score. Compare scores only for the same target, checkpoint distances, timing and measurement policy, and scoring ruleset; equivalent displayed scores tie. Different routes are permitted, but terrain and conditions are not normalized.
4. Use a versioned, deterministic scoring model with canonical distance and duration fields, distinct from iOS and watchOS views. A watch offering the challenge must support local setup, start, and review without a paired phone or network, without overloading the ordinary watch run UI. Device-local data is sufficient; no game account or network service.

## Risks / Trade-offs

- Requiring full coverage can withhold a score on a route with poor reception. Reporting measured splits and clearly distinguishing missing data from slow running is preferable to a misleading score.
- A final sprint cannot erase prior error, but a particular checkpoint spacing still determines which fluctuations the game sees. Visible checkpoint definitions are part of the challenge.
