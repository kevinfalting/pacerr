## Goals / Non-Goals

**Goals:** One optional presentation choice covering all six branches, one distinctly Pacerr visual family, and a straightforward Default reset. The app still behaves identically on a run.

**Non-Goals:** Official seals, branch branding or endorsement, PT scoring modes, military affiliation verification, app-wide layout variants, cloud-synced appearance, and App Store listing icon changes.

## Design Direction

Keep the Pacerr mark and silhouette recognizable at Home Screen size. Use one quiet accent and at most a small decorative image on setup, Settings, or results. Keep the active run's primary pace display visually stable, with the runner’s configured pace-status colors (or their defaults) and accessibility cues unchanged. Sketch directions for review, not final art:

| Option | Original visual direction |
| --- | --- |
| Default | Existing Pacerr treatment |
| Air Force | Midnight-blue running lane drawn like a runway |
| Army | Earth-tone contour lines curving into a track |
| Coast Guard | Bright orange buoy-inspired dot and clean wave lines |
| Marine Corps | Crimson coastline horizon meeting a running lane |
| Navy | Deep-blue wake tapering into parallel lane marks |
| Space Force | Charcoal and violet orbit line wrapping a lane curve |

Use no official seals, insignia, branch emblems, or close imitations. Service names identify the inspiration, not affiliation. Keep names as localizable text outside the artwork.

## Decisions

- Preview in the existing Settings flow. Preview does not modify app appearance or the installed icon. Selecting a theme immediately applies the in-app accents and requests the matching bundled icon through the supported iOS alternate icon API. Selecting Default restores the existing theme and requests the primary icon.
- Keep the chosen in-app theme and the actual installed icon distinct. If iOS rejects or cannot apply the icon change, keep the theme, report that the icon did not change, and allow a retry when available. Never silently claim success or repeatedly request a switch.
- Save appearance locally on the device. Honor the system light/dark mode and evaluate large text, contrast, and grayscale. Theme assets cannot encode core run state or obscure controls.

## Verification

Use simulator screenshots across the setup, Settings, active-run, and results screens in Default and each branch theme, including dark mode and large text. Use a supported iPhone to verify actual Home Screen changes, failure handling, persistence and Default reset.

## References

- [Apple: Configure alternate app icons](https://developer.apple.com/documentation/xcode/configuring-your-app-to-use-alternate-app-icons)
- [USAGov: U.S. military branches](https://www.usa.gov/us-military)
- [Air Force symbol display guidelines](https://www.trademark.af.mil/Air-Force/The-Air-Force-Symbol/Display-guidelines/)
