# Tasks

## 1. Confirm scope and inventory

- [ ] 1.1 Confirm the initial language tags, region variants, and fallback expectations before authoring translations; list every known app-owned string by screen and state, including VoiceOver and plist usage descriptions.
- [ ] 1.2 Document native, regional, and in-app language responsibilities; define release checks for missing entries, placeholder mismatches, and plural variants.

## 2. Implement localization

- [ ] 2.1 Add and migrate the Settings language preference and build a deterministic resolver for system language order, override, variant matching, unsupported preferences, and English fallback.
- [ ] 2.2 Pass the resolved context through setup, Settings, live run, and summary without replacing the tracker or navigation. Convert literals, computed copy, raw enum labels, alerts, and accessibility strings to bundled keys and translated templates.
- [ ] 2.3 Separate numeric/elapsed formatting from translations and from measurement preferences. Add all reviewed translations to the Xcode targets and validate built iOS permission description resources.

## 3. Adapt and verify UI

- [ ] 3.1 Review each initial language on a small iPhone and at large text sizes; keep shared adaptive components and document language-specific exceptions with screenshots or fixture examples where appropriate. Verify mirroring and mixed-direction numeric content using an RTL test locale.
- [ ] 3.2 Test system matching, upgrade/default, retained override, returning to System Default, offline behavior, and switching the language on setup, mid-run (including GPS waiting), and on the completed summary. Keep stable test identifiers independent of translated labels.
- [ ] 3.3 Check translation completeness, typed placeholders and plural forms, VoiceOver order and announcements, app-owned permission recovery, and localized iOS usage text on Simulator or device before shipping each language.
