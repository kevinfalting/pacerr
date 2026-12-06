## Why

Pacer can turn steady pacing into a personal challenge without becoming a race or making the everyday run screen busier. Nail the Pace rewards runners for repeatedly hitting their chosen pace, not for finishing fastest.

## What Changes

- Add an optional Nail the Pace challenge with an explicit target pace and a fixed measured checkpoint schedule.
- Score accuracy from the absolute split error at each checkpoint. Explain missing data and show coverage rather than manufacturing a score.
- Keep play and results local by default, available offline, and separate from a normal run. Consider a compact, standalone watch experience.

## Capabilities

### New Capabilities

- `nail-the-pace`: Private, opt-in pacing challenge and accuracy result.

### Modified Capabilities

- None.

## Impact

Affects optional run setup, measurement, and personal results. Can reuse track measurements from #28 if available but does not require that feature. No change to default run flow, ghost challenges, official test scoring, backend, leaderboards, or stakes.
