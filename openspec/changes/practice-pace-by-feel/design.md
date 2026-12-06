## Context
Pacer's normal live screen gives runners a gap to target. This drill removes that feedback for a short, explicit interval so runners can calibrate by feel.

## Goals / Non-Goals
- Keep ordinary run setup and the live screen unchanged by default.
- Use the same drill state and result semantics on iPhone and standalone Apple Watch.
- Do not force a speed, require completion of the planned intervals, assume track or lane detection, collect telemetry, or change how normal runs are scored.

## Decisions
1. Present the planned interval count, distance, and target before an explicit start. Offer one measured lap or short measured segment first, with optional progression to three; never advance the runner's difficulty automatically. The drill controls feedback, not the target chosen by the runner.
2. Compare measured segment time with target time for that distance (distance multiplied by target seconds per unit, with consistent units). Show signed time deviation with plain-language faster/slower labels; keep unrounded math platform-neutral and round only the display.
3. Accept measured track lap marks or positively confirmed distance checkpoints. A stale or missing crossing is not a successful boundary. Keep timing, indicate unavailable measurement, and report the interval as unverified if it cannot be recovered; never extrapolate a split across an untrusted gap.
4. Use one shared visibility state for every live surface. While blind, suppress instantaneous pace, live gap, and derived metrics such as finish prediction, as well as speed-up/slow-down cues in speech, sound, or haptics. Keep neutral checkpoint confirmations and safety status. Apply this policy to Siri pace queries (see #15) and Lock Screen or Dynamic Island activities (see #34) when present. A completed checkpoint may show its own result, not the next segment's live data.
5. Reveal is deliberate and immediately marks the attempt assisted practice, not comparable to a fully blind attempt. End always remains accessible and does not imply completion. Use native watch interactions for a standalone run without requiring a phone, network, or account. Any companion surfaces mirror the same visibility policy or omit comparison data.

## Risks / Trade-offs
- Timing alone is still a hint; we retain it for orientation and safety.
- Indoor or poor GPS conditions can produce fewer comparable results. Prefer explicit unverified status over a guessed score.
- Embedded cue, lock screen, accessibility, and companion surfaces can accidentally disclose live pace; verify each supported route before release.
