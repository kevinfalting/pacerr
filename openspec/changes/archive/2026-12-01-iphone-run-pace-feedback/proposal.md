# Proposal

## Why

Runners who are targeting a specific pace need an immediate, intuitive way to tell whether they are ahead of or behind that goal while running. This change establishes the first App Store-ready iPhone MVP for live pace-gap feedback, building on a proven personal use case and leaving room to add watch and Android support later.

## What Changes

- Let a runner set a target pace and start an arbitrary-distance run.
- Track run distance and elapsed time with the iPhone and provide continuous, smoothed feedback against the target pace.
- Present one large signed distance value in feet: positive when ahead and negative when behind, with a green background at or ahead of target and red when behind.
- Support continuous runs without pause handling in the MVP, then show distance, elapsed time, average pace, and target pace in a post-run summary that the runner can exit.
- Defer Apple Watch and Android apps to later work; an iPhone is required for this release.

## Capabilities

### New Capabilities
- `run-pace-feedback`: Configure a target pace, track a run, and display live signed distance ahead of or behind target pace.

### Modified Capabilities

None.

## Impact

This introduces an iOS application, including location and motion/run-session behavior, a live run screen, and App Store distribution preparation. The initial implementation is phone-only; Apple Watch and Android are outside this change.
