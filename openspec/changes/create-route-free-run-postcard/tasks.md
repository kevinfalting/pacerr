## 1. Presentation model

- [ ] 1.1 Adapt saved canonical trajectories to bounded relative pace bands without accepting original route, health, identity, or wall-clock data.
- [ ] 1.2 Add tests for complete, sparse, absent, pause-spanning, and degenerate trajectories.

## 2. Preview and sharing

- [ ] 2.1 Add localized postcard entry in iPhone saved run details and accessible static preview; preserve live-run and finish screens.
- [ ] 2.2 Render PNG and optional silent H.264 MP4 on-device. Respect Reduce Motion and keep static available throughout.
- [ ] 2.3 Verify export allowlists and neutral metadata/default fields, generic filenames, no sidecars, and temporary-file cleanup on success, cancellation, or interruption.
- [ ] 2.4 Present the native share sheet only from an explicit action on a successful preview; give failures a retry or static fallback without modifying history.

## 3. Validation

- [ ] 3.1 Verify airplane-mode creation and handoff to a local share destination, PNG/MP4 decoding, and read-only behavior against a saved run.
- [ ] 3.2 Verify actual exported metadata for both formats and test missing GPS/distance, Watch-originated records, and baseline pacing-screen regressions.
