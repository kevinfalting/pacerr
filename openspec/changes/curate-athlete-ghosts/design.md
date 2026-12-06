## Context

A published split gives elapsed time at a known distance, not a GPS trace or a continuous speed record. Historic checkpoint timing and pacing gaps between them must not be presented as equally certain.

## Goals / Non-Goals

**Goals:** Browse a small approved offline catalog, see each performance's source and timing coverage, then choose it as the reference for an ordinary local run. Compare at the same elapsed time on any course, using the existing ghost replay rules.

**Non-goals:** User-submitted public catalog, scraping, downloading live data, simulating undocumented splits, exact GPS routes, rankings, official result verification, sponsorship or athlete endorsement, and deciding which features are paid.

## Decisions

- **Published checkpoints, not an invented track.** Use the #24 platform-neutral elapsed-ms and cumulative-distance-mm profile. Mark this source as split-derived and keep source metadata separate from the replay curve. Store only documented checkpoints in the curve. Between eligible consecutive checkpoints, estimate distance linearly and label it as estimated. Outside documented coverage, including holes and after the last checkpoint, do not extrapolate. Do not infer a zero checkpoint unless the timing basis supports it. Validate that checkpoints share a consistent clock and distance basis.
- **Review every entry before release.** Record source, event, timing basis (for example, gun or chip time when known), credited attribution, and evidence permitting redistribution in the intended territories or releases. Verify permission, license, or public-domain status for each component used, including any name, likeness, branding, or imported artwork where applicable; public accessibility alone is not approval. Use neutral catalog presentation without images or logos by default and never suggest endorsement. Hold unapproved entries out of release and retire withdrawn entries in the next applicable catalog update. If terms require immediate revocation or network checks, exclude the entry from an offline bundle.
- **Bundle a versioned catalog.** Keep data and rights references in reviewable build inputs; display appropriate source/credit information offline. Do not include coordinates, original routes or biometrics. Do not phone home when someone browses, selects, or races an entry. Use synthetic fixtures for development and tests; no real names or real datasets in this change.
- **Native on Apple, portable data.** Provide native iPhone discovery and a compact already-bundled selection and replay on Watch where the independent replay is supported. A Watch with the profile installed must be able to run without iPhone or network. Keep catalog decoding and profile fields independent of Apple storage, networking, and UI so an Android implementation can use the same files.

## Risks / Trade-offs

- Sparse splits can make the estimated trace misleading. Limit replay to reviewed continuous intervals and disclose coverage before selection and when displaying estimates.
- New catalog entries need review and distribution via app updates in this first version. That cost is preferable to adding a backend, analytics or unclear content rights.
