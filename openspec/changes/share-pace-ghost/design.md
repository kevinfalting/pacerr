## Goals / Non-Goals

**Goals:** A friend receives a replayable pace profile, not a location history. Export and import work without an account or connection. The format is verifiable independently of Swift, local databases, and Apple frameworks.

**Non-goals:** A GPX route, a personal backup, synced libraries, running live together, a public directory, and curated celebrity content.

## File contract

Use a self-contained UTF-8 JSON document with a `format` discriminator (proposed `pacerr-pace-ghost`) and a `profile` that conforms to the versioned replay curve in `race-a-past-run`. The v1 profile defines `version`, `durationMs`, and ordered `segments` of `{elapsedMs, distanceMm}` samples. Times are elapsed from the reference start and distance is cumulative. Gap semantics come from replay: no interpolation between segments and no extrapolation beyond coverage. No coordinates, route geometry, health samples, names, wall-clock timestamps, account or device identifiers, run IDs, or source filenames in the payload. Use a generic export filename; a recipient can name a ghost locally after preview, without changing the portable schema.

## Decisions

- **Explicit send and import.** Use the phone's system share/file interface. Show what is included before handoff; an invite, direct upload, or service access is never required. File preview displays duration and usable distance or coverage, not a claim that a file came from a named person. Opening a file does not save, start, or replace a run.
- **Validate or decline.** Treat the payload as inert, untrusted data. Publish finite file-size, sample-count, and numeric limits shared by all platforms, and enforce them before allocating or saving a profile. Reject malformed, wrong-type, unsupported-version, extra-field, unordered, or out-of-range inputs; do not run links or nested external references. A failure leaves existing runs and ghosts untouched. Do not silently bridge, fill, or truncate missing reference data.
- **Local replay.** Keep imported profiles separate from recorded runs and make them selectable through the replay flow only after explicit import. They must not turn into logged workouts or share automatically. A duplicate valid import should offer the existing local ghost rather than cluttering the library.

## Platform Applicability

iPhone and Android use the same v1 schema and common test fixtures, with their respective share/file pickers. A Watch runner should be able to use a ghost once its route-free profile is provisioned, without a nearby phone. Watch file import or transfer UI is separate, and replay must not depend on live connectivity.

## Verification

Round-trip one synthetic profile with gaps through independent reader and writer fixtures. Check that the files contain no hidden metadata and that invalid, unsupported, oversize, and canceled imports leave stored data unchanged. Verify imported ghosts use the same comparison behavior as local ghosts.
