## Decisions

### Single setting, independent directions

Offer Off, Tones, and Spoken cues in existing Settings. Off is the default. Ahead (ease off) and Behind (speed up) each have a separate switch and positive distance threshold. For example, with Behind enabled at 100 feet and Ahead disabled, the runner hears only a sustained-enough departure across 100 feet behind. Tone mode lets the runner choose distinct, brief sounds for enabled directions from a small built-in set and preview each explicitly. Spoken mode uses short localizable instructions and does not depend on Siri or a network service. Preview never starts monitoring or changes active crossing state.

Use the current gap unit at input and display, and preserve the physical threshold across unit changes and visual theme changes; do not round the stored threshold on reformatting. Audio thresholds are independent of the visual On target tolerance and colors (#6, #18). Changes made during a run apply to subsequent crossings and are persisted without changing target, elapsed time, measured distance, or the visual gap.

### Fresh crossings, not alarms on every update

Use the existing smoothed signed distance gap when it is usable (#8). Emit at most one cue when a continuous sequence of valid readings crosses an enabled boundary. Do not repeat while remaining outside it. A return inside the threshold by a defined hysteresis margin rearms that direction. Choose and document a margin and short cooldown to suppress jitter/flapping while retaining meaningful cues, and cover them with deterministic tests. Edits, enabling a direction, the first reading, and reacquisition establish a baseline rather than replaying a crossing. If the first reading after a reset is already outside a boundary, rearm only after returning inside the rearm margin. GPS loss, ending, and disabling audio cancel pending cues. Do not queue missed cues for playback later.

### Respect the current listening context

Test the supported low-interruption audio path and mix with existing playback, rather than pausing or replacing it. Use the runner's current route, including headphones where supported. Respect system interruptions; if a cue cannot be delivered safely or promptly, skip it without changing live tracking. No silent loop or extra GPS is used to keep the app alive. Test with an actual locked iPhone during an active run, music or a podcast playing, and both built-in and Bluetooth output. Verify which system settings limit cues; do not imply the app can override them.

### Watch applicability

Adapt for Watch (#19). The hands-free benefit is strong for Watch-only runs, but first validate standalone output routing, background workout constraints, wrist-down behavior and simple controls on a physical Watch disconnected from iPhone. The iPhone proposal does not require simultaneous delivery; if supported in paired runs later, the devices must avoid playing duplicate cues for the same crossing. Existing Siri readback and pace commands (#15, #16) remain independent.

## References

- [Apple: AVAudioSession mixWithOthers](https://developer.apple.com/documentation/avfaudio/avaudiosession/categoryoptions-swift.struct/mixwithothers)
- [Apple: Running workout sessions on Apple Watch](https://developer.apple.com/documentation/healthkit/running-workout-sessions)
