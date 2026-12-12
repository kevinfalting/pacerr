## Scope

The colors are supplemental signals, not the pace state. Reuse the existing Ahead, On target, Behind, and unavailable state decisions; do not infer them from the color or change their thresholds. Leave all other theme decoration unchanged.

## Decisions

- In Settings, show separately labeled controls for Ahead and Behind with named, curated swatches, current selections, and a preview of actual text and gap values. Preserve green for Ahead and red for Behind if there is no saved pair. The palette should include alternatives that do not depend on distinguishing red from green, such as tested blue and orange variants.
- Only allow pairs that are distinguishable under the supported appearances and contrast settings. Explain an unavailable pairing and retain the current valid pair rather than silently changing the other color. No arbitrary hex input. Use semantic swatch identifiers and light/dark variants; test text and control contrast on the actual rendered surfaces, not just the preview.
- Apply valid selections immediately and persist them on the device. Reset restores only the pace color defaults. On target uses the neutral pace treatment with its own label; GPS waiting/unavailable uses its own neutral message without an old number or ahead/behind color. Appearance themes cannot override the chosen pace colors.
- Use visible text and signed distance for available pace, with equivalent accessibility semantics. Differentiate Without Color remains usable; do not require a runner to tell the swatches apart to understand pace.

## Verification

Check the curated pair combinations and the preview in light and dark mode, with Increase Contrast and Differentiate Without Color. Exercise a mid-run change, large text and VoiceOver, loss and recovery of GPS, relaunch, reset, and a decorative theme change if the theme is implemented.

## Reference

- [Apple: Testing system accessibility features](https://developer.apple.com/documentation/accessibility/testing-system-accessibility-features-in-your-app)
