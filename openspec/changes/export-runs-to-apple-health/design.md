## Context

Local history owns the stable run ID, workout dates, measured stats, and ordered recorded route. HealthKit is a destination, not the source of truth. Apple documents [associating routes with workouts](https://developer.apple.com/documentation/healthkit/creating-a-workout-route) and [requesting access](https://developer.apple.com/documentation/healthkit/authorizing-access-to-health-data).

## Goals / Non-Goals

Let people choose when Pacerr writes to Apple Health and whether it includes precise locations. Do not import or inspect other apps' workouts, change how Pacerr measures runs, delete from Health automatically, or add vendor-specific integration.

## Decisions

- **Manual is the default.** Opening settings, ending a run, or browsing history in Manual never triggers a Health request or write. An explicit save can start the authorization flow on a supported device.
- **Automatic is forward-only and local.** It starts only after a recorded run finishes and is committed locally. Opting in does not sweep historical runs or export saved runs imported from iCloud. Explain how an independent Apple Watch recording can still produce a separate workout.
- **Precise route sharing is a separate opt-in.** Explain what is shared before requesting route authorization; support workout-only export. Preserve recorded times and coordinates; do not synthesize locations or bridge missing segments as measured movement. Timer-only runs can export a duration without fabricated route, distance, energy, or heart rate.
- **Keep a recoverable write state.** Track workout identity and route outcome separately. Use deterministic metadata derived from the Pacerr run ID, paired with local export bookkeeping; evaluate Apple's [sync identifier/version metadata](https://developer.apple.com/documentation/healthkit/hkmetadatakeysyncidentifier) with signed-device tests. Validate process interruption/retry between the workout and route writes. Resume the failed step instead of recreating a saved workout. If reconciliation needs further Health access, design and document the minimum needed before requesting it.
- **Settings apply prospectively.** Switching to Manual, revoking relevant permissions, or opting out of route sharing halts future writes of the affected kind, including pending automatic retries once Pacerr detects the change. It does not delete anything already written. A later manual save is deliberate.
