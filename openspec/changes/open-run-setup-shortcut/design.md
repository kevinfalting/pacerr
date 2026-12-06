## Context

Pacerr starts on run setup when no run or result is active, and already restores the remembered target. A Home Screen icon alone may not save a tap. The meaningful use cases are a hardware launch path and a reusable voice or Shortcuts action; ordinary launch stays available.

## Goals / Non-Goals

**Goals:** One named system action that brings the runner to Pacerr with their normal target ready. Existing location readiness, unit selection, and explicit Start Run all continue to behave normally.

**Non-Goals:** Hands-free run start/stop, new pace presets, a goal calculator, interrupted-run recovery, background shortcut execution of a workout, agent access to app data, and open-ended natural-language controls.

## Decisions

- Register one foreground App Intent and App Shortcut, using the launch mechanism appropriate to Pacerr’s iOS 17 minimum. An example Siri invocation is “Get ready to run with Pacerr”; verify the registered phrase on a compatible device. The runner chooses whether to assign the action to the Action button or create a Home Screen shortcut; the app does not change system settings.
- Route idle launches to the normal setup screen with existing saved target and unit behavior. An active run takes priority over setup, and an already visible run result remains intact. Normal setup GPS warm-up and the location permission flow still apply, but the action itself does not grant permission, start the timer, or add route points.
- Expose no run record, route, or Health information in the intent result. Siri and Shortcuts use the same named action; no separate AI integration is needed.

## Risks / Trade-offs

- This may not add enough over tapping the icon. Before deciding to ship, compare opening the saved target by the existing icon and by the configured action or voice phrase on a phone. Do not make the shortcut part of onboarding.
- Action button availability and Siri invocation depend on device and system configuration. Test on a compatible device and keep the normal app flow unchanged.

## References

- [Apple App Intents](https://developer.apple.com/documentation/appintents)
- [Run shortcuts with the Action button](https://support.apple.com/guide/shortcuts/run-shortcuts-with-the-action-button-apdfea15680b/ios)
