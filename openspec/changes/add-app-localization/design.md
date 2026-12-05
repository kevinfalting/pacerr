# Design

## Current seams

`PacerrApp` owns preferences and passes bindings into the run screens. `SettingsView` renders several labels from enum raw values, `PacerrApp.swift` includes computed headings and an elapsed-time string built with a fixed format, and `RateEditor` and `Shared/RateFormat.swift` build rate and picker text. `Shared/AppSettings.swift` already uses the device locale for initial measurement choices. `Pacerr/Info.plist` owns the location usage description. Translate at these presentation boundaries rather than passing translated text through run state or persistence.

## Launch locale matrix

Use [Apple’s App Store Connect localization list](https://developer.apple.com/help/app-store-connect/reference/app-information/app-store-localizations) as the scope for Pacerr’s in-app translations. This is a snapshot of its 50 entries for this proposal; Apple metadata localization itself is not part of this work. Shared resources are fine where separate region wording is not useful, but every listed locale must resolve to the intended copy and receive its own capture. Record the native localization identifiers and aliases in the implementation; keep Chinese scripts distinct. The English development resources remain the last fallback.

| Group | In-app locales |
| --- | --- |
| English and regional variants | English (Australia), English (Canada), English (UK), English (US) |
| Chinese scripts | Simplified Chinese, Traditional Chinese |
| French, Portuguese, and Spanish | French, French (Canada), Portuguese (Brazil), Portuguese (Portugal), Spanish (Mexico), Spanish (Spain) |
| Other European languages | Catalan, Croatian, Czech, Danish, Dutch, Finnish, German, Greek, Hungarian, Italian, Norwegian, Polish, Romanian, Russian, Slovak, Slovenian, Swedish, Turkish, Ukrainian |
| Middle Eastern languages | Arabic, Hebrew |
| South Asian languages | Bangla, Gujarati, Hindi, Kannada, Malayalam, Marathi, Odia, Punjabi, Tamil, Telugu, Urdu |
| Other East and Southeast Asian languages | Indonesian, Japanese, Korean, Malay, Thai, Vietnamese |

## Decisions

### Resolve language, region, and measurement preference independently

Store a language mode alongside existing preferences: System Default, or a stable BCP 47 tag for a bundled language. Older saved settings decode as System Default without losing their existing units or target. Show language names in their own language and provide a recognizable way back to System Default. Resolve System Default with the platform’s preferred localization order and supported language matching, respecting script and region variants, rather than guessing from the current region or cutting tags at a hyphen. An explicit supported choice wins until cleared. An unsupported saved tag returns to System Default. If no preferred language matches, resolve to English. A missing individual translation may fall back safely in a development build, but it is a release validation failure, not an advertised partly translated language.

Use the device’s regional settings for numeric formatting defaults, independently of the UI language; preserve the user's explicit unit and rate selections. Format numeric values with the regional configuration and render them inside the selected language’s complete translated phrases. Decide punctuation, bidirectional isolation, unit order, and whether to wrap signed figures at the presentation layer. Format elapsed durations without treating them as wall-clock time, and preserve precision and numerical meaning.

### Own translations in Xcode, not in business logic

Use source-controlled [Xcode string catalogs](https://developer.apple.com/documentation/xcode/localizing-and-varying-text-with-a-string-catalog) for app copy and an InfoPlist localization resource for text read by iOS. Every supported translation is a concrete value authored in the repository and bundled on-device. Put interpolation and plural rules in complete localized templates with translator context; do not assemble sentences from fragments or use raw enum values as localized labels. Keep stable internal identifiers, persisted values, UI test identifiers, and logs language-neutral. Audit every user-facing route and state, including navigation, alerts, GPS readiness and recovery, picker options, no-pace and no-average states, abbreviations, and VoiceOver labels, values, and announcements. The Pacerr name may remain a proper noun. Do not attempt to change the language of iOS-owned chrome or system buttons.

### Inject the resolved presentation without remounting a run

Resolve app-owned text through one explicit localization context and inject it at the presentation root. Use the resolved language/bundle for computed text and platform locale/layout direction where appropriate for SwiftUI components; do not assume changing the SwiftUI environment alone re-localizes prebuilt strings, system prompts, or strings resolved against the default bundle. Refresh System Default when returning to the app where iOS exposes changed preferences. When the runner explicitly changes language, update the app-owned screen and open sheet in place, keeping navigation, settings draft, active tracker and timing, and completed results intact. Do not set global language preference keys or reset the app’s root identity.

### Customize UI by language only where it improves the result

Start with a shared adaptive layout and semantic leading/trailing placement. Provide narrowly scoped, testable presentation variants by resolved language or script where review shows a need. For example, a long-label translation may put a measurement selector below its label instead of beside it. A right-to-left variant should mirror navigation and reading order without inverting the sign or breaking the order of an elapsed-time or pace value. Use a compact translated action only where it retains a clear accessible label and the same behavior. Keep run actions, pace math and settings bindings shared. Document each exception and why it exists, rather than cloning whole screens.

## Validation and trade-offs

Automate checks for missing strings, placeholders, plural variants, and accessibility identifiers. Visual language review is a separate Simulator screenshot pass covering all 50 locales, not a vendor or native-speaker sign-off gate. Capture setup, Settings, a GPS-waiting run, a run with pace data, and summary on a small iPhone Simulator at standard and large Dynamic Type. Use repeatable location/time fixtures and name captures by locale, screen, and text size. Compare visibility, clipping, key controls, layout hierarchy, numeric direction, and intended language-specific variants; equivalent behavior does not require pixel-identical layouts. Verify language switching and run state separately with automated tests. iOS-owned alerts and usage descriptions follow iOS localization behavior; the in-app toggle does not control the language of an already-presented system prompt.
