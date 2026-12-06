## 1. Build portable exports

- [ ] 1.1 Generate a GPX 1.1 track from one completed run with recorded coordinates, timestamps, and segment boundaries.
- [ ] 1.2 Test against the GPX 1.1 schema using a synthetic multi-segment run and verify timer-only runs do not produce a file.

## 2. Expose the export

- [ ] 2.1 Add a results export action and precise-location disclosure usable from both completion and Run History.
- [ ] 2.2 Present the iOS share sheet with Save to Files, handle failure and cancellation, and clean up temporary files when safe.
- [ ] 2.3 Test offline export and cancellation; manually verify import of a synthetic fixture in a GPX-compatible app.
