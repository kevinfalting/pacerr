## Why

A runner racing a ghost should be able to sense whether it is pulling away or being caught without reading a screen or hearing spoken statistics.

## What Changes

- Add an optional, off-by-default Audible Ghost setting for a local ghost race, with short illustrative footsteps that suggest the ghost's relative position and movement.
- Preview Ahead, Alongside, and Behind, and offer a distinct nonspatial option or silence if a listener cannot distinguish the directional effect.
- Stop playback when the ghost comparison is unavailable. Keep ordinary audio, haptics, and the live screen independent.

## Capabilities

### New Capabilities
- `audible-pace-ghost`: Optional headphone feedback for the existing local ghost gap.

### Modified Capabilities
- None.

## Impact

Depends on the valid local replay gap in #24; a shared profile from #25 uses the same replay path. No new route permissions, motion-based listener tracking, network service, or paywall. This proposal does not implement app code.
