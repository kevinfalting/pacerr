## Purpose

Lets runners use Pacerr offline in a supported language, with familiar regional number formatting and run screens adapted to that language.

## ADDED Requirements

### Requirement: Cover Apple’s App Store locale list

Pacerr SHALL support all 50 locale variants enumerated in the design matrix for the initial localization release. It MAY share translations between compatible variants when the wording fits both. It SHALL resolve every listed locale without falling back to an unrelated language.

#### Scenario: Select a listed locale variant
- **WHEN** the iPhone prefers a listed language or locale, with no in-app override
- **THEN** Pacerr uses that variant’s intended copy, or intentionally shared copy for the same language and compatible script

### Requirement: Resolve localization from device preferences

With no supported explicit override, Pacerr SHALL use the first supported localization that matches the iPhone’s effective preferred-language order, including applicable iOS per-app language preference. Matching SHALL respect language and compatible script or region variants. When no supported localization matches, Pacerr SHALL use its English development localization. A saved choice that is no longer supported SHALL behave as System Default.

#### Scenario: Find a supported device preference
- **WHEN** there is no app override and the iPhone lists an unsupported language ahead of a supported one
- **THEN** Pacerr uses the supported preference rather than choosing a language based on device region

#### Scenario: Fall back safely
- **WHEN** neither an explicit selection nor any effective device language is supported
- **THEN** Pacerr shows English content rather than untranslated keys or a broken screen

### Requirement: Bundle complete app translations

Pacerr SHALL bundle authored translations for all app-owned text and accessibility content in every supported language. It SHALL use localized templates for variable and plural content. Its translations SHALL work offline without a service or downloads. Pacerr SHALL also bundle localized usage descriptions for permission prompts; iOS controls the system prompt language.

#### Scenario: Use Pacerr offline in a supported language
- **WHEN** a runner uses setup, Settings, active run, and summary while offline in a supported language
- **THEN** app-owned text and accessibility content use the selected language without untranslated keys or text in an unrelated fallback language

#### Scenario: Present a system location prompt
- **WHEN** iOS presents a location permission prompt in a supported system-selected localization
- **THEN** the prompt can use Pacerr’s bundled location usage description for that localization without requiring the in-app preference to control iOS-owned elements

### Requirement: Localize measurement presentation without changing run data

Pacerr SHALL format numeric portions using device regional preferences and present them using the resolved app language’s measurement phrases, with correct signs, ordering, and accessible labels. Changing language SHALL NOT change measured values, pace calculations, selected units, or the format selection. An unavailable reading SHALL remain unavailable.

#### Scenario: Combine a language override and a different number locale
- **WHEN** a runner chooses a supported display language different from the device’s regional number conventions
- **THEN** Pacerr presents translated measurement labels with device regional number formatting
- **AND** the same measurements and units are preserved

### Requirement: Adapt run screens to supported languages

Pacerr SHALL make setup, Settings, active run, and summary usable in each supported language on supported screen sizes and at accessibility text sizes. It SHALL allow language- or script-specific layouts and controls where needed, while retaining the same actions, state, accessibility, and ability to glance at run status. When the language reads right to left, the app SHALL use a corresponding reading order while preserving the meaning of signed and numeric values.

#### Scenario: Lay out a longer translation
- **WHEN** translated labels do not fit side by side on a small screen at large text size
- **THEN** the screen reflows or selects a language-specific presentation without obscuring or clipping essential run actions or measurements

#### Scenario: Review localized screens before release
- **WHEN** a build is prepared for the initial localization release
- **THEN** an iPhone Simulator screenshot set covers every supported locale at standard and large text sizes on setup, Settings, active run, and summary
- **AND** visual review confirms the essential controls and measurements are visible, with intentional locale-specific differences allowed

#### Scenario: Present a right-to-left run
- **WHEN** Pacerr uses a right-to-left localization
- **THEN** control placement and accessibility reading order follow that language
- **AND** signed pace gap and elapsed duration keep their numerical meaning
