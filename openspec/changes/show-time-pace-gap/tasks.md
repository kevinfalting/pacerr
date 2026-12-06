## 1. Gap format

- [ ] 1.1 Add and persist Distance/Time in the current Settings and preserve the stored distance unit when switching.
- [ ] 1.2 Convert the existing signed gap using the active target speed and render localized units, readable sign/state, and no numeric value with stale data.

## 2. Verification

- [ ] 2.1 Check positive, negative, zero, sub-second, minute-scale, and unit-independent conversion fixtures, including a target edit without a gap reset.
- [ ] 2.2 Check switching mid-run, persistence, VoiceOver, and largest supported Dynamic Type. Confirm existing cue thresholds and live measurement are unchanged.
- [ ] 2.3 Verify the compact standalone Watch adaptation with no phone available when implemented.
