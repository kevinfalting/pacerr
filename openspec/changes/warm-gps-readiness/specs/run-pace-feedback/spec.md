## ADDED Requirements

### Requirement: Prepare location before and between runs

When Pacerr is active in the foreground and has precise location authorization, the app SHALL prepare for a location fix before the first run and after a run ends. Preparation SHALL stop when the non-running app leaves the active foreground, loses authorization, or reaches its bounded idle timeout. An idle refresh SHALL be available. The app SHALL NOT request location authorization on launch without an explicit runner action.

#### Scenario: Open setup with precise location authorized
- **WHEN** the runner opens Pacerr with precise location already authorized and no active run
- **THEN** foreground location preparation starts before the runner taps Start Run

#### Scenario: End a run and prepare for another
- **WHEN** the runner ends an active run while Pacerr is in the foreground
- **THEN** the app finalizes the summary and leaves location preparation active with no avoidable stop and restart
- **AND** preparation samples do not affect the completed summary

#### Scenario: Idle preparation expires or leaves the foreground
- **WHEN** the runner leaves the app or lets the idle preparation window expire without starting a run
- **THEN** passive location requests stop and the app does not present a stale fix as ready

#### Scenario: Launch before granting permission
- **WHEN** the runner opens Pacerr without deciding on location authorization
- **THEN** the app explains location readiness without prompting
- **AND** an explicit readiness action or Start Run can request When In Use authorization

### Requirement: Make location readiness visible

The app SHALL show a top-of-screen indicator on setup, during a run, and on the completed summary. The indicator SHALL report readiness using the availability, freshness, and horizontal accuracy of accepted fixes, distinguish idle and authorization-related limitations from searching, and communicate without requiring color.

#### Scenario: A usable location fix becomes available
- **WHEN** a fix satisfies the same location-quality policy used for run feedback and precise location is authorized
- **THEN** the visible and accessible indicator reports that GPS is ready

#### Scenario: A location fix becomes stale
- **WHEN** the most recent usable fix becomes too old to use
- **THEN** the indicator stops showing ready, even if no new location callback arrives

#### Scenario: Location is unavailable due to permissions
- **WHEN** location authorization is denied, restricted, or limited to approximate location
- **THEN** the indicator explains the relevant limitation rather than showing ready

### Requirement: Keep preparation separate from run measurements

The app SHALL keep foreground preparation separate from run recording and SHALL NOT count, retain in a run, or transmit preparation time or location samples. If the runner has the necessary authorization, an in-progress search SHALL NOT disable Start Run. Active tracking and existing lock-screen behavior SHALL continue until End Run.

#### Scenario: Start after moving during preparation
- **WHEN** the runner moves before Start Run and starts a run with preparation active
- **THEN** run time and distance begin at zero and the first acceptable location at or after Start Run becomes the run's location baseline
- **AND** movement before Start Run is not added to distance or pace feedback

#### Scenario: Start while GPS is still searching
- **WHEN** an authorized runner taps Start Run before a usable fix is ready
- **THEN** elapsed time begins immediately and unreliable pace feedback remains visibly unavailable until accepted data arrives
