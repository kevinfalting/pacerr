# Proposal

## Why

Pacerr currently mixes English SwiftUI literals, rendered strings, and labels derived from enum values. Some numbers already use the device locale, but there is no single language preference or way to adapt a screen for a particular language. Translating literal strings alone would leave gaps in permissions, accessibility, and the large pace display where fit matters most.

## What Changes

- Make the iPhone’s preferred language the default, resolving to the best supported translation. Add a persistent Settings choice to follow the device or use one bundled language. Changes to the app language apply immediately without losing the current run or screen.
- Bundle explicitly authored translations in the app for every supported language. No translation vendor, runtime translation, downloadable packs, or network dependency.
- Localize Pacerr’s labels, messages, controls, measurements, and accessibility speech throughout setup, Settings, active run, and summary. Localize Pacerr’s text in system permission prompts using iOS resources, with system-controlled language selection.
- Allow language- or script-specific presentation where the common layout is not good enough, including alternative text arrangement, control presentation, and reading direction. All variants retain the same functionality and run behavior.
- Target all 50 languages and locale variants in Apple’s App Store localization list at the time of this proposal. Use that list for in-app scope, not for App Store listing changes. Unsupported device languages still fall back to a supported localization.
- Review the UI through iPhone Simulator screenshots for every target locale. Layouts may differ intentionally where needed; the same controls, run state, and metrics must remain available.

## Capabilities

### New Capabilities

- `app-localization`: Resolve device and app language preferences, bundle complete translations, format measurements, and adapt presentation by language.

### Modified Capabilities

- `app-settings`: Add a language preference and place the Settings gear on the trailing edge so it mirrors for right-to-left layouts.

## Impact

Touches Settings, app view composition, formatting, permission descriptions, Xcode resources, and test infrastructure. It does not change run tracking, target calculations, GPS permissions, saved units, the minimum iOS version, or App Store metadata localization.
