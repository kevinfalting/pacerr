## Decisions

- Default off, saved locally. Use the existing Settings screen and provide no new control on the live pacing surface. Turning the map on or off changes only presentation: same layout, status colors, current target, and run controls. The large time and/or distance gap remains dominant in any configured presentation.
- Prototype the native muted MapKit basemap with a subdued route line, minimal labels, a readable overlay, and no gestures or navigation. If pace, status, or controls cannot remain legible with large text, high contrast, or any supported palette, prefer the plain surface.
- Feed the trace with accepted samples from the current run, drawing separate segments across known gaps. Do not invent positions or feed the display's simplified geometry back into tracking. Follow only a fresh accepted position, pace camera updates, and show no marker that implies a stale fix is current.
- Map rendering must not block tracking or acquire location independently. If tiles are unavailable, keep the trace on a plain background when useful; if the trace is unusable, show the normal pacing screen. Off means no live map is rendered or requested for that screen.
- Use Apple's mapping service only when the runner enables the map; disclose that the native basemap can require network access. Do not send the recorded route to a Pacerr service or introduce analytics, geocoding, or sharing.
- Watch remains intentionally glance-first and unchanged; a separate explicit map in results can be reviewed with route history later.

## Reference

- [Apple MapKit MapStyle](https://developer.apple.com/documentation/mapkit/mapstyle)
