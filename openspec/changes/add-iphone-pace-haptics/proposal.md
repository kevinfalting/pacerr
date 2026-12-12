## Why

Runners who carry only an iPhone should be able to feel a pace cue without having to listen to speech or tones. Apple Watch haptics remain available independently.

## What Changes

- Add an optional iPhone haptics toggle, off by default, with distinct Ahead and Behind previews.
- Reuse the same configurable pace boundaries as audio and Watch cues. Suppress stale and missed cues, and select only one device for a given wrist or phone cue in a paired run.
- Support native feedback on eligible foreground iPhones. Gate screen-locked or pocket delivery on real-device tests and tell users honestly which mode is available.

## Capabilities

### New Capabilities
- `iphone-pace-haptics`: Independent iPhone tactile pace feedback.

### Modified Capabilities
- None.

## Impact

- Depends on common cue settings and semantics from #21. Coordinates output routing with Watch haptics (#35) and paired live runs (#20), without requiring Apple Watch.
- Does not change measurement, apply a billing decision, add a background service, or require audio. Spec only.
