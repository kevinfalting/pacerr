## Goals / Non-Goals

**Goals:** Convey a ghost drifting ahead, drawing alongside, or dropping behind with short, low-key footstep cues on a compatible personal audio route. Make the effect understandable before running and unobtrusive in use.

**Non-goals:** Real position, navigation, persistent footstep loops, positional disclosure, changing the ghost comparison, guaranteed front/back localization, microphone or head-tracking access, or additional active-screen controls.

## Decisions

- **Use existing comparison state.** Map the current valid route-free distance gap and its change to relative ghost-position states. An Ahead ghost means the runner is behind it. Use stable bands and rate-limited cues on meaningful transitions; avoid flapping with measurement noise or using GPS heading to place the sound. Alongside is a neutral reference, not a finish or passing confirmation.
- **Preview before relying on it.** Compare a listener-relative spatial rendering with two distinctly recognizable nonspatial rhythms and an alongside reference in Settings. Do not assume standard stereo distinguishes front from back. Where results are unreliable, offer a user-selected fallback or silence, never an automatic change to spoken instructions.
- **Mix gently or stay silent.** Use brief, modest cues on the selected supported headphones, with low default level and explicit opt-in. Do not override system volume, pause or duck other media, auto-route to speaker, or promote the audio as a substitute for situational awareness. If #21 audio is also enabled, give its enabled cues priority and skip an overlapping ghost cue; a ghost cue never changes #35 or #37 haptics.
- **Treat audio as optional output.** Cut playback on stale/unavailable comparison, route loss, interruption, stopping or ending the ghost race, or disabling the setting. Never catch up missed effects. No audio workaround may keep tracking alive or change its lifecycle.
- **Validate native behavior.** On iPhone, prototype bounded mono samples in [AVAudioEnvironmentNode](https://developer.apple.com/documentation/avfaudio/avaudioenvironmentnode) and [mixing with other audio](https://developer.apple.com/documentation/avfaudio/avaudiosession/categoryoptions-swift.struct/mixwithothers). Verify current routing, physical-device perception and usable playback with a locked iPhone on supported headphones. Treat Watch-only playback as a separate capability check during a signed workout; no promise until validated. Keep event semantics platform-neutral for Android.
