## Why

A runner rehearsing a test or race may want to start easy and finish faster. One fixed target cannot express that plan, and hand-editing the target at every boundary adds work mid-run.

## What Changes

- Offer an optional, ordered plan of distance-based segments and target rates on iPhone setup. Keep the normal single-target setup intact.
- Show the current segment target and gap against the planned progress curve. Advance segments only as measured distance reaches their boundaries; do not end the run automatically.
- Review a wrist-first, offline Watch rendition and preserve a platform-neutral plan model for Android.

## Capabilities

### New Capabilities
- `planned-pace-splits`: Configure and follow an optional distance-based pace plan during a run.

### Modified Capabilities
- None.

## Impact

- Run setup, pacing math, and compact progress display. Coordinates with #11 without replacing its fixed-target editing behavior.
- Separate from saved presets, track lap marks, rematch analysis, and purchase decisions. No app code in this proposal.
