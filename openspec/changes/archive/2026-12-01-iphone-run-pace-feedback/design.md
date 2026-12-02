# Design

## Context

See proposal.md for the product motivation and scope. This is a new iOS application in an otherwise empty repository. The MVP tracks outdoor runs with the iPhone and presents a live gap in feet against a pace selected before the run.

## Goals / Non-Goals

**Goals:**

- Keep pace-gap computation independent from screen rendering so the calculation can be tuned and verified separately.
- Continue tracking and updating feedback while the app is in an active run, including when the screen is locked if iOS permits the configured location session.
- Make the active run screen readable at a glance and accessible without relying on color alone to convey the sign.

**Non-Goals:**

- Apple Watch app, phone-free Watch tracking, Android app, route maps, social features, and pause/resume behavior.
- Historical run browsing, trends, and social features; the MVP presents stats for the just-completed run.

## Decisions

### Native iOS application

Build the first release as a native iOS app using Swift and SwiftUI, with Core Location for GPS updates and a supported background location configuration for an active run. This keeps the location and lifecycle behavior close to the platform and allows App Store distribution without introducing a cross-platform layer before Android is in scope. A cross-platform framework remains a future option if Android becomes active work.

### Pace-gap calculation

Represent target pace as a duration per distance unit, and compare the GPS-derived traveled distance with expected distance at elapsed active-run time. Convert the signed distance delta to feet for the primary display; positive is ahead and negative is behind. Keep units explicit internally and avoid deriving the gap from instantaneous pace, which would amplify noisy short-term speed readings.

### GPS smoothing

Filter incoming location samples and smooth the resulting signed distance gap before display. Reject invalid or low-quality samples based on location accuracy and timestamp, and avoid letting a single jump dominate the displayed value. Start with a small rolling time window or exponential filter and tune its response on-device: too little smoothing flickers, while too much makes feedback feel delayed. The exact filter and parameters are implementation tuning choices, not user-facing contract.

### Run screen

Use a single prominent signed feet value as the primary content. Set the background green for zero or positive values and red for negative values; include an explicit plus or minus sign so the meaning remains clear without color perception. Keep start and end actions distinct from the feedback value, and request location permission in context before tracking begins. When the runner ends a run, stop location updates and show a summary with distance, elapsed time, average pace, and target pace. Exiting the completed run view returns to the main view.

### Run lifecycle and location permission

A run begins only after the user explicitly starts it and required location authorization is available. During an active run, maintain location updates with the iOS background mode and a clear activity indicator or system-provided live status where appropriate. If permission is denied, GPS is unavailable, or signal quality is insufficient, explain that reliable pace feedback cannot currently be calculated rather than presenting a misleading number. The MVP does not pause; ending a run stops location updates.

## Risks / Trade-offs

- [GPS drift or multipath can distort distance, especially on a track] → Filter poor samples and smooth the displayed gap; validate with real runs and expose a clear unavailable state when location quality is inadequate.
- [Smoothing can make the number lag behind the runner] → Tune the filter for a short response time and evaluate the trade-off during outdoor testing.
- [Background location affects battery and requires clear permission messaging] → Track only during an explicitly active run, stop immediately on end, and request only the location access necessary for active-run tracking.
- [Color-only meaning may exclude some users] → Always show an explicit signed number, and maintain sufficient text/background contrast.

## Migration Plan

No existing app or user data exists to migrate. Establish the iOS app structure, configure location usage descriptions and background behavior, and prepare the app for App Store review. If a release is rolled back, remove the release from distribution; no server-side migration is required.

## Open Questions

- Exact target pace entry controls and supported pace units can be finalized during UI implementation, provided runners can set a valid pace before starting.
- Exact smoothing parameters require on-device running evaluation and can be tuned without changing the behavior contract.
