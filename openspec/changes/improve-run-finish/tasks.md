## 1. Deliberate finish

- [ ] 1.1 Add an accessible, prominent End Run entry point and explicit confirmation with a safe cancel or dismissal.
- [ ] 1.2 Verify confirming ends once; cancellation, dismissal, and waiting preserve the active run and its advancing timer.

## 2. Outcome-first summary

- [ ] 2.1 Add the target outcome and directional difference using the completed run's measured average and original target.
- [ ] 2.2 Show a comparison-unavailable result for timer-only runs and preserve details, unit updates, and exit.
- [ ] 2.3 Add unit tests for target comparison in pace and speed, near-equal formatting, and the unavailable result.

## 3. User flow verification

- [ ] 3.1 Cover cancel, confirm, and summary exit in simulator UI tests.
- [ ] 3.2 Check reachability, reading order, and text fit at large Dynamic Type and with VoiceOver; verify the result does not depend on color.
