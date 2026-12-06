## Context

Run history (#9) proposes a canonical time/distance trajectory separate from GPS route coordinates. Use only a minimized view of saved trajectory data; the postcard is a visual artifact, not a serialized workout.

## Goals / Non-Goals

**Goals:** A shareable pace keepsake; private, offline creation; an accessible review before any handoff; no change to ordinary pacing.

**Non-Goals:** Maps or route-like shapes, social feed, public gallery, analytics, custom text/photo imports, automatic sharing, watchOS creation, and a new interchange format.

## Decisions

1. **Pass only relative pace data to the renderer.** Resample the coverage-valid time/distance delta pairs into a bounded set of relative elapsed-time buckets; reduce each to a coarse pace band and mark gaps separately. Use abstract bars along a straight lane, never map geometry, direction, elevation, or an identifiable route outline. Don't synthesize pace from missing data, zero-duration bins, or interpolation across coverage gaps. For wholly unusable data show a neutral static card labeled “Pace data unavailable,” without offering motion.
2. **Preview the output, not just an approximation.** A static PNG is the initial selection. A sufficiently sampled run can optionally produce a short silent H.264 MP4 from the same presentation model. Preview the exact selected file locally before explicit Share. Reduce Motion suppresses animation playback by default; VoiceOver describes the pattern and any unavailable data, and visual encoding does not depend on color alone. Localize visible and spoken copy.
3. **Allowlist only export payload essentials.** Generic filenames, no sidecar or embedded original workout, no accounts or workout IDs, GPS, absolute dates, location/health/device fields, creation times or other identifying container metadata. Permit technical headers necessary for decoding only; exclude or neutralize default identity/date fields. Hand off the chosen local file through the system share sheet only after a second explicit action following preview. Clean temporary files after completion or cancellation once no share consumer needs them; use stale-file cleanup after interruption. The destination chosen by the runner may then handle its own copy.
4. **Scope to saved run details on iPhone.** WatchOS should keep its primary live pacing role; a run recorded on Watch can use the same postcard action after its saved history is available on iPhone. Preserve the baseline live-run and finish experiences. Keep the view model independent of Apple-specific APIs so another platform can render the same concept.

## Risks / Trade-offs

- Coarsening loses detail but reduces disclosure; the shared artifact is private by design, not proof of anonymity.
- A long run must not allocate a frame or UI element per raw sample. Bound bucket count, clip duration, and output dimensions; rendering failures must not touch the run record.
- Encoders can silently insert metadata. Inspect output files and test representative outputs from actual devices and simulator builds.
