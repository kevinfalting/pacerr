## 1. Pace status and presentation

- [ ] 1.1 Add an independently testable classification of the existing smoothed gap, using entry and exit thresholds in a canonical distance unit; cover first sample, near-target jitter, and direct reversal.
- [ ] 1.2 Show the label with the existing large signed gap only when feedback is available. Preserve waiting and permission guidance, and reset presentation state when feedback is unavailable or a new run begins.
- [ ] 1.3 Expose the label and number to accessibility without relying on color or announcing each update. Check largest Dynamic Type, contrast, and VoiceOver reading order.

## 2. Verification

- [ ] 2.1 Verify a deterministic simulated run for Ahead, On target, Behind, unit changes, and loss and return of pace feedback. Verify existing GPS/metric tests still pass.
- [ ] 2.2 Check that the status is readable and not distracting during a short device run. Record any tolerance tuning or limitations.
