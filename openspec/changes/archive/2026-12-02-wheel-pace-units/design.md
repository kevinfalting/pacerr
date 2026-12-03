# Design

## Context

Pacerr currently stores the target as seconds per mile. The setup view parses two text fields, while the tracker uses that rate to calculate the expected distance. The active screen and summary format rates as minutes and seconds per mile.

## Goals / Non-Goals

**Goals:** Provide whole-number wheel entry for rate formats that can represent an in-range target, make tracking match the displayed target, and preserve saved values and units.

**Non-Goals:** Change the GPS pipeline, smoothing, the feet used for the live gap, or the units of total distance and elapsed time.

## Decisions

### Choose defaults from the device

Use device settings for defaults when they express the relevant preference. For first-use pace units, read [Foundation's locale measurement system](https://developer.apple.com/documentation/foundation/locale/measurementsystem-swift.property), which honors the iPhone's measurement override. Use minutes per mile for US and UK measurement settings and minutes per kilometer for metric or unrecognized settings. These choices follow [CLDR road-distance preferences](https://www.unicode.org/cldr/charts/50/supplemental/unit_preferences.html) and the [minutes-per-mile or minutes-per-kilometer convention for running](https://support.strava.com/en-us/articles/15401806-pace-speed). Feet and meters remain selectable. Seed the initial value from the existing 10:00/mi default and use the device locale for rendering numbers. Once saved, an app choice takes precedence over locale defaults.

### Separate the conversion reference from the displayed tracking target

Represent rates internally in seconds per mile. Keep a conversion reference from the last manual wheel edit (or the initial target), separate from the rounded wheel value and its selected direction, distance, and time units. On a format change, convert directly from the reference using distance and time factors and the reciprocal for speed. Round to the nearest supported value, rounding halfway values up, and use that positive wheel value to compute the effective tracking rate. A wheel edit resets the reference to the edited rate. Converting from successive rounded values would introduce drift and a hidden tracking target would disagree with the screen.

### Use duration wheels for pace and numeric wheels for speed

Use whole seconds for pace, grouped into minutes and seconds or hours, minutes, and seconds when the selected format calls for it. Use whole numeric values for speed, with a single wheel that shows each speed as one value. Allow targets equivalent to 0.5 through 30 miles per hour. Keep each wheel within the whole values that fall in this range, and omit unit pairs with no eligible whole value. Round conversions to the nearest selectable value and track that value. Label direction and units explicitly, support VoiceOver adjustment, and keep the layout usable at larger text sizes.

### Retain the display format with each run

Use the same rate format for setup, active target, and summary. Capture the displayed value, corresponding effective rate, and selected format at run start. Format the measured average separately using that format. Continue to show an unavailable average when there is too little data to calculate it.

## Risks / Trade-offs

- Converting to a unit with coarse increments can materially change the effective target, especially near the minimum. Keep the selected value visible, track to it exactly, and preserve the conversion reference so switching back recovers the prior value.
- Move a saved target beyond the pacing range to the nearest selectable value. If a saved speed format has no selectable values, keep the distance unit and use hours.
- Many unit combinations can crowd the setup screen. Keep the target wheel visible and place the pace, speed, and unit controls in a format sheet.

## Migration Plan

Prefer complete saved preferences and restore the last displayed value and format when both are selectable. Persist the conversion reference as well, so switching back still works after relaunch. Migrate a legacy seconds-per-mile preference to minutes per mile regardless of device settings, using the nearest selectable value. Apply device defaults only if there is no saved target or format. Keep the legacy seconds-per-mile preference readable by the previous app version.
