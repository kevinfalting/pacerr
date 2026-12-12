## Context

An active target can be tuned without rewriting the distance expected before the change (#11). A spoken command should use that same operation, not add a separate tracking path.

## Goals / Non-Goals

**Goals:** Two named, bounded Siri actions; one clear, persistent step; immediate changes for the same active run; reliable audible confirmation.

**Non-Goals:** Starting or ending a run, arbitrary natural-language target entry, changing the next-run preset, route or Health data access, and adding or requiring new on-screen Faster/Slower controls.

## Decisions

- **One shared step.** Store the step as a canonical change in time per distance, independent of the current display format. Present 5, 15, and 30 seconds per mile or their equivalent, defaulting to 15 seconds per mile. Conversion of a label must not change the stored quantity. Derive a speed target only after applying the pace step. Existing or future in-app relative controls shall use the same setting.
- **Two predictable actions.** Register Faster and Slower as named App Shortcuts scoped to Pacerr. Faster subtracts the step from time per distance; Slower adds it. Say the actual committed new target in current units only after success. If the resulting rate is outside the supported physical range, explain the limit and leave the target as-is; do not silently clamp.
- **One active-run update path.** Apply the operation once at its commit time to the same run and actual target, serialized with in-app edits. If the run ends or is replaced before commit, do not update any run. Do not wake a new run, reset GPS, or change already accrued expected distance. An unavailable pace reading does not change which target is active or manufacture a reading.
- **Prove the hands-free path.** Use App Intents with a lifecycle and authentication policy that fit the supported OS versions and Apple’s rules. First verify a signed build on a supported iPhone while an actual run is active, moving, screen locked, music playing, and while app is backgrounded. If iOS cannot safely reach the existing run owner or requires unlock, never queue a delayed target edit; leave the run unchanged, explain the limitation when possible, and keep the in-app editor as the fallback. Do not claim hands-free support for unverified configurations.

## Risks / Trade-offs

- Spoken phrases can be misrecognized. Use unambiguous Pacerr-specific phrases and localized readback, and test repeats and rejection without applying unexpected changes.
- The saved physical step may not be an integer when converted to the other distance unit. Round for presentation only. If the rounded current-format readback would conceal a successful adjustment, include the new time-per-distance equivalent at sufficient precision to distinguish it.
- Locked-device Siri behavior depends on system settings and the OS. If the target use case cannot be validated, keep the action out of the release until its scope is reconsidered.

## References

- [Apple App Intents](https://developer.apple.com/documentation/appintents)
- [Apple App Shortcuts](https://developer.apple.com/documentation/appintents/app-shortcuts)
- [App Intent runtime modes](https://developer.apple.com/documentation/appintents/appintent/supportedmodes)
