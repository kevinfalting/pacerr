## Goals / Non-Goals

**Goals:** Let an iPhone-only runner feel discrete cues in place of Pacerr audio if they choose. Keep the same trigger and rearm behavior regardless of output device.

**Non-Goals:** Guaranteed background haptics on all hardware or iOS versions, workarounds to keep an app active, notification-based vibration spam, new GPS behavior, copying iOS APIs to Android, or changing which workouts can run on Apple Watch alone.

## Decisions

- **One optional output channel.** In existing pace feedback settings, allow iPhone haptics independently of Off, Tones and Spoken audio settings. Reuse each direction's enable switch, physical threshold, freshness, rearm margin, and no-replay rule. Preview intentionally; changing settings or restoring GPS is not a cue.
- **Native and unambiguous.** Use the platform haptic capability on supported iPhone hardware. Prototype simple distinct Ahead and Behind patterns (such as one brief tap vs. two). Avoid claiming both can be told apart if device support or testing does not bear that out. If unsupported, explain, keep tracking available, and never substitute a sound unless the runner already opted into audio.
- **Prove pocket use separately.** Apple's Core Haptics docs describe engine stops after backgrounding or audio interruptions. Continued location tracking is not evidence of haptic delivery. Prototype using supported iOS APIs in authorized runs; validate timing and perceptibility with screen locked, actual pocket carry, music, interruption and common system settings on physical iPhones. Start with supported foreground behavior. Only enable or advertise locked delivery on validated configurations; do not hold the device awake, play silent audio, send unwanted notifications, or request capabilities to bypass system policy.
- **One tactile device per cue.** When both phone and Watch haptics are configured for a paired run, select a tactile output device explicitly; don't play on both or switch mid-run without the runner's choice. No additional Watch data or routes are needed. Standalone Watch behavior remains independent of iPhone choice.
- **Platform applicability.** The event and pace thresholds remain portable. iOS patterns and capabilities are native; Android would implement its own output, which is out of scope.

## References

- [Apple: Preparing your app to play haptics](https://developer.apple.com/documentation/corehaptics/preparing-your-app-to-play-haptics)
- [Apple: Playing haptics](https://developer.apple.com/design/human-interface-guidelines/playing-haptics)
