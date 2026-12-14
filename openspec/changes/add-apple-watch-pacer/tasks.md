## 1. Watch target and pacing core

- [ ] 1.1 Add and configure the native watchOS target, documented deployment target and Xcode signing, Watch resources, and companion packaging without changing the iPhone minimum.
- [ ] 1.2 Adapt the shared pacing core to Watch measurements and test signed gaps, units, pace start, and stale/reacquired fixes with fixtures.
- [ ] 1.3 Wire authorized workout and location lifecycle, with permission, competing-session, and interruption handling and no implicit Health export.
- [ ] 1.4 Implement foreground GPS warm-up and refresh on Watch. Test freshness, expiration, stopping idle requests, and exclusion of pre-start fixes from run measurements.

## 2. Watch UI and validation

- [ ] 2.1 Implement on-watch setup, glanceable live feedback, deliberate finish, and results.
- [ ] 2.2 Verify background continuity and pace accuracy on a physical GPS-capable Watch with the phone unreachable; test reduced wrist display, leaving and reopening the app, denied access, interrupted GPS, and finish.
- [ ] 2.3 Document the Watch applicability decision in Pacerr’s OpenSpec review guidance for future features, including what works without a phone.
- [ ] 2.4 Verify smaller watch screens and VoiceOver; verify the iPhone build unchanged and confirm the combined archive contains the independently runnable Watch app.
- [ ] 2.5 Verify GPS readiness on a physical Watch with the iPhone unreachable. Check opening setup, starting while searching, starting after moving during warm-up, and preparing again after finish.

## 3. Paired live run viewing

- [ ] 3.1 Prototype live snapshots in both directions on physical paired devices at the supported OS versions. Verify an open companion receives updates with the recording iPhone locked or the recording Watch wrist lowered.
- [ ] 3.2 Publish authoritative pace snapshots and render the live companion view on iPhone and Watch. Test run identity, stale and out-of-order updates, reconnection, completion, and independent runs that overlap while offline.
- [ ] 3.3 Verify on a physical pair that a run started on either device becomes visible on the other, stays recorded by its starting device through disconnection, and clears from the companion after the recorder ends it.
