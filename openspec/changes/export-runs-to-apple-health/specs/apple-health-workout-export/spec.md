## Purpose

Let runners decide when Pacerr saves completed workouts and recorded routes to Apple Health without affecting local run history.

## ADDED Requirements

### Requirement: Choose when to save workouts to Apple Health
The app SHALL offer Manual and Automatic modes in Settings, defaulting to Manual. Manual SHALL require an explicit per-run action from completed results or history. Automatic SHALL require opt-in and SHALL export only runs recorded on this device, completed after opt-in, and committed to local history. Saving locally SHALL NOT depend on HealthKit.

#### Scenario: Save a run intentionally
- **WHEN** a runner in Manual mode opens a completed run
- **THEN** the app does not write it to Apple Health or request Health permission until the runner chooses Save to Apple Health

#### Scenario: Enable automatic saves with existing history
- **WHEN** a runner enables Automatic, finishes and saves a new local run, and later receives another run via iCloud
- **THEN** only the newly completed local run is eligible for an automatic write
- **AND** existing and imported runs can still be saved by explicit action

#### Scenario: Return to manual mode
- **WHEN** a runner switches Automatic off
- **THEN** the app stops initiating automatic writes or automatic retries
- **AND** previously exported workouts remain in Apple Health

### Requirement: Respect workout and route sharing choices
With workout write authorization, Pacerr SHALL export the running activity with saved start and end times, duration, and measured distance when available. It SHALL write precise recorded locations only if route sharing has separately been enabled with informed consent and the required authorization. Unavailable measurements SHALL NOT be invented.

#### Scenario: Export without a route
- **WHEN** a workout is authorized but route sharing is off or unavailable
- **THEN** Pacerr can save the workout alone and makes clear that no route was written

#### Scenario: Export an authorized recorded route
- **WHEN** a completed run has recorded locations and the runner has opted into and authorized route sharing
- **THEN** the associated workout route contains recorded active-run locations in time order with their original timestamps
- **AND** warm-up fixes and invented gap points are excluded

#### Scenario: Export a timer-only run
- **WHEN** the runner exports a completed run without usable measurements
- **THEN** Health receives its recorded workout timing without fabricated distance, route, or physiological metrics

#### Scenario: Health access is unavailable or revoked
- **WHEN** HealthKit is unavailable or the required permission is denied or subsequently revoked
- **THEN** Pacerr does not initiate unauthorized writes, explains what could not be saved, and leaves the local run accessible

### Requirement: Recover from incomplete Health writes without duplicates
The app SHALL track workout and route outcomes separately and use the stable run identity to prevent duplicate Pacerr workouts on repeated actions or retries. It SHALL show whether the workout saved, an opted-in route is still pending or failed, or nothing was written.

#### Scenario: Retry a route after the workout already saved
- **WHEN** Health accepts the workout but the route write fails and the runner retries after resolving the blocker
- **THEN** Pacerr resumes the route operation for the existing workout rather than creating another workout
- **AND** the result reflects whether the route was actually saved

#### Scenario: Save the same completed run again
- **WHEN** a manual action or automatic retry requests a write after that run's workout has already been exported
- **THEN** the app does not create a second Pacerr workout for the same run
