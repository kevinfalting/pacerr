## Goals / Non-Goals

**Goals:** One optional set of running- and service-inspired themes, one distinctly Pacerr visual family, and independent selection of appearance, icon, and high contrast. The app still behaves identically on a run.

**Non-Goals:** Official seals, branch branding or endorsement, PT scoring modes, military affiliation verification, app-wide layout variants, cloud-synced appearance, and App Store listing icon changes.

## Design Direction

Keep the Pacerr mark and silhouette recognizable at Home Screen size. Use one quiet accent and at most a small decorative image on setup, Settings, or results. Keep the active run's primary pace display visually stable, with the runner’s configured pace-status colors (or their defaults) and accessibility cues unchanged. Sketch directions for review, not final art:

| Option | Original visual direction |
| --- | --- |
| Default | Existing Pacerr treatment |
| Track Night | Deep navy, white lane lines, and a small amber scoreboard accent |
| Trailhead | Pine green and sandstone; topographic contours on the icon and results only |
| Retro Stopwatch | Cream and charcoal, static split-flap-inspired numerals, and a stopwatch icon |
| Air Force | Midnight-blue running lane drawn like a runway |
| Army | Earth-tone contour lines curving into a track |
| Coast Guard | Bright orange buoy-inspired dot and clean wave lines |
| Marine Corps | Crimson coastline horizon meeting a running lane |
| Navy | Deep-blue wake tapering into parallel lane marks |
| Space Force | Charcoal and violet orbit line wrapping a lane curve |

Use no official seals, insignia, branch emblems, or close imitations. Service names identify the inspiration, not affiliation. Keep names as localizable text outside the artwork.

## Decisions

- In Settings → Appearance, keep Theme and Home Screen Icon separate. Start with Default theme and Primary icon for a user with no saved choices. In the icon picker, offer Primary and each bundled design, plus an explicit Match Theme option. Changing or resetting the theme does not change a manually selected icon. When Match Theme is enabled, an explicit theme change requests its bundled icon, or the primary icon for Default. Preview does not change either selection. Provide a way to restore all Appearance defaults; this must not reset the separate ahead/behind palette.
- High Contrast is a separate, free, local control that works with every theme. Honor system Increase Contrast even if the app toggle is off. Strengthen foreground/background separation and borders without replacing configured ahead/behind colors; retain text and numeric cues. Decorative layers must give way to readability.
- The iPhone owns these decorative and icon choices. For a future Watch app, consider only a subtle equivalent accent if it passes glanceability tests; Watch parity and alternate icons are not required by this proposal.
- Keep the chosen in-app theme and the actual installed icon distinct. If iOS rejects or cannot apply the icon change, keep the theme, report that the icon did not change, and allow a retry when available. Never silently claim success or repeatedly request a switch.
- Save appearance locally on the device. Honor the system light/dark mode and evaluate large text, contrast, and grayscale. Theme assets cannot encode core run state or obscure controls. Keep the same layout and interaction targets. Retro numerals must be static, support localized digits and Dynamic Type, and fall back to the standard type style if needed.

## Verification

Use simulator screenshots across the setup, Settings, active-run, and results screens in Default and each theme, including dark mode, large text, and high contrast. Verify both independent and matching choices on a supported iPhone, including failure, persistence, and reset.

## References

- [Apple: Configure alternate app icons](https://developer.apple.com/documentation/xcode/configuring-your-app-to-use-alternate-app-icons)
- [USAGov: U.S. military branches](https://www.usa.gov/us-military)
- [Air Force symbol display guidelines](https://www.trademark.af.mil/Air-Force/The-Air-Force-Symbol/Display-guidelines/)
