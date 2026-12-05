# Design

## Current seams

`PacerrApp` owns preferences and passes bindings into the run screens. `SettingsView` renders several labels from enum raw values, `PacerrApp.swift` includes computed headings and an elapsed-time string built with a fixed format, and `RateEditor` and `Shared/RateFormat.swift` build rate and picker text. `Shared/AppSettings.swift` already uses the device locale for initial measurement choices. `Pacerr/Info.plist` owns the location usage description. Translate at these presentation boundaries rather than passing translated text through run state or persistence.

## Decisions

### Resolve language, region, and measurement preference independently

Store a language mode alongside existing preferences: System Default, or a stable BCP 47 tag for a bundled language. Older saved settings decode as System Default without losing their existing units or target. Show language names in their own language and provide a recognizable way back to System Default. Resolve System Default with the platform’s preferred localization order and supported language matching, respecting script and region variants, rather than guessing from the current region or cutting tags at a hyphen. An explicit supported choice wins until cleared. An unsupported saved tag returns to System Default. If no preferred language matches, resolve to English. A missing individual translation may fall back safely in a development build, but it is a release validation failure, not an advertised partly translated language.

Use the device’s regional settings for numeric formatting defaults, independently of the UI language; preserve the user's explicit unit and rate selections. Format numeric values with the regional configuration and render them inside the selected language’s complete translated phrases. Decide punctuation, bidirectional isolation, unit order, and whether to wrap signed figures at the presentation layer. Format elapsed durations without treating them as wall-clock time, and preserve precision and numerical meaning.

### Own translations in Xcode, not in business logic

Use source-controlled [Xcode string catalogs](https://developer.apple.com/documentation/xcode/localizing-and-varying-text-with-a-string-catalog) for app copy and an InfoPlist localization resource for text read by iOS. Every supported translation is a concrete reviewed value bundled on-device. Put interpolation and plural rules in complete localized templates with translator context; do not assemble sentences from fragments or use raw enum values as localized labels. Keep stable internal identifiers, persisted values, UI test identifiers, and logs language-neutral. Audit every user-facing route and state, including navigation, alerts, GPS readiness and recovery, picker options, no-pace and no-average states, abbreviations, and VoiceOver labels, values, and announcements. The Pacerr name may remain a proper noun. Do not attempt to change the language of iOS-owned chrome or system buttons.

### Inject the resolved presentation without remounting a run

Resolve app-owned text through one explicit localization context and inject it at the presentation root. Use the resolved language/bundle for computed text and platform locale/layout direction where appropriate for SwiftUI components; do not assume changing the SwiftUI environment alone re-localizes prebuilt strings, system prompts, or strings resolved against the default bundle. Refresh System Default when returning to the app where iOS exposes changed preferences. When the runner explicitly changes language, update the app-owned screen and open sheet in place, keeping navigation, settings draft, active tracker and timing, and completed results intact. Do not set global language preference keys or reset the app’s root identity.

### Customize UI by language only where it improves the result

Start with a shared adaptive layout and semantic leading/trailing placement. Provide narrowly scoped, testable presentation variants by resolved language or script where review shows a need. For example, a long-label translation may put a measurement selector below its label instead of beside it. A right-to-left variant should mirror navigation and reading order without inverting the sign or breaking the order of an elapsed-time or pace value. Use a compact translated action only where it retains a clear accessible label and the same behavior. Keep run actions, pace math and settings bindings shared. Document each exception and why it exists, rather than cloning whole screens.

## Validation and trade-offs

Confirm the launch-language matrix before adding translations. Treat completeness, correct placeholders, plural forms, and coverage of permission and accessibility text as release gates for each shipped language. Exercise a baseline locale, an expanded pseudo-localization, and a right-to-left presentation test even if no right-to-left language ships in the first batch. Separately test every shipped language on a small iPhone layout and at large Dynamic Type, including VoiceOver and an active-run language switch. iOS-owned alerts and the metadata they read follow iOS localization behavior; the in-app toggle cannot guarantee relocalization of an already-presented system prompt.
