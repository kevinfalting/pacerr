## Purpose

Offer iPhone runners a trustworthy pace glance without unlocking or interrupting their run.

## ADDED Requirements

### Requirement: Show the current iPhone run outside the app

When Live Activities are permitted, Pacerr SHALL offer a read-only Lock Screen view and a Dynamic Island presentation on supported hardware for the active iPhone run. The full view SHALL show elapsed time and fresh signed pace gap in selected units, or its availability status, without relying on color. Tapping SHALL open the matching run if it is still active.

#### Scenario: Check pace without unlocking

- **WHEN** an iPhone runner locks the phone with an enabled Live Activity and a fresh reading
- **THEN** the Lock Screen can show the same signed gap and units as Pacerr without exposing precise locations or workout history

#### Scenario: Tap to return to Pacerr

- **WHEN** the runner taps the active run's Live Activity
- **THEN** the app opens that run after any required system unlock, without modifying it

### Requirement: Stop showing pace when it cannot be trusted

Pacerr SHALL withhold the numeric gap as soon as available activity content is stale or reports unavailable pace. It SHALL NOT project measurements or use a displayed snapshot as evidence that tracking still runs. Ending a run SHALL end its Live Activity and relaunch SHALL reconcile stale activities.

#### Scenario: Updates are interrupted

- **WHEN** GPS becomes unusable or the system stops delivering fresh snapshots
- **THEN** the activity shows an unavailable or stale message instead of passing off an old gap as live

#### Scenario: Finish with a Live Activity displayed

- **WHEN** the run ends in Pacerr
- **THEN** the activity no longer presents it as active and its link cannot reopen a different run as though it were the original run

### Requirement: Keep the pacing session independent of the activity

Pacerr SHALL use on-device Live Activity updates without a backend or push configuration. Disabling, dismissing, or failing to display the activity SHALL NOT start, stop, or otherwise change the underlying run. The activity SHALL NOT include coordinates, routes, Health data, or prior runs.

#### Scenario: Dismiss the Live Activity during a run

- **WHEN** the runner dismisses the activity or iOS disables it while recording
- **THEN** the run continues unchanged in the app and the removed surface is not repeatedly recreated during that run
