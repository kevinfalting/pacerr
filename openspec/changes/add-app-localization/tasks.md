# Tasks

## 1. Confirm scope and inventory

- [ ] 1.1 Map all 50 launch locales to native localization identifiers and verify fallbacks; inventory app-owned strings by screen and state, including accessibility and usage descriptions.
- [ ] 1.2 Document native, regional, and in-app language responsibilities; define release checks for missing entries, placeholder mismatches, and plural variants.

## 2. Implement localization

- [ ] 2.1 Add and migrate the Settings language preference and build a deterministic resolver for system language order, override, variant matching, unsupported preferences, and English fallback.
- [ ] 2.2 Pass the resolved context through setup, Settings, live run, and summary without replacing the tracker or navigation. Convert literals, computed copy, raw enum labels, alerts, and accessibility strings to bundled keys and translated templates.
- [ ] 2.3 Separate numeric/elapsed formatting from translations and from measurement preferences. Add all bundled translations to the Xcode targets and validate built iOS permission description resources.

## 3. Adapt and verify UI

- [ ] 3.1 In the separate language-review session, capture and compare Simulator screenshots for all 50 locales on a small iPhone at standard and large Dynamic Type. Include setup, Settings, active run (GPS waiting and with pace data), and summary. Record layout issues and intentional variants, including real Arabic, Hebrew, and Urdu RTL cases.
- [ ] 3.2 Test system matching, upgrade/default, retained override, returning to System Default, offline behavior, and switching the language on setup, mid-run (including GPS waiting), and on the completed summary. Keep stable test identifiers independent of translated labels.
- [ ] 3.3 Automate coverage for missing strings, typed placeholders and plural forms; verify accessibility labels, app-owned permission recovery, and localized iOS usage resources before release.
