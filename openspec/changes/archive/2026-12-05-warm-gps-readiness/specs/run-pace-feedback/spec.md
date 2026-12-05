## ADDED Requirements

### Requirement: Prepare location before and between runs

When Pacerr is active in the foreground and has precise location authorization, the app SHALL prepare for a location fix before the first run and after a run ends. Preparation SHALL stop when the non-running app leaves the active foreground, loses precise location access, or reaches its bounded idle timeout. An idle refresh SHALL be available.

#### Scenario: Open setup with precise location authorized
- **WHEN** the runner opens Pacerr with precise location already authorized and no active run
- **THEN** foreground location preparation starts before the runner taps Start Run

#### Scenario: End a run and prepare for another
- **WHEN** the runner ends an active run while Pacerr is in the foreground with precise location access
- **THEN** the app finalizes the summary and leaves location preparation active with no avoidable stop and restart
- **AND** preparation samples do not affect the completed summary

#### Scenario: Idle preparation expires or leaves the foreground
- **WHEN** the runner leaves the app or lets the idle preparation window expire without starting a run
- **THEN** passive location requests stop and the app does not present a stale fix as ready

### Requirement: Require precise location access to start a pace run

At startup, the app SHALL check device Location Services, location authorization, and accuracy. If services are enabled and authorization is undecided, it SHALL request When In Use access on foreground startup. Start Run SHALL be disabled until services are enabled and the app has precise location access. If access is missing, the app SHALL explain why and offer recovery guidance while keeping setup, Settings, and other navigation available.

#### Scenario: Grant precise access at startup
- **WHEN** a runner with Location Services enabled opens Pacerr before deciding on location access
- **THEN** Pacerr shows the system prompt on startup and keeps Start Run disabled while it is pending
- **AND** granting precise access enables Start Run
- **AND** a subsequent tap starts elapsed time at zero regardless of time spent at the prompt

#### Scenario: Start is unavailable without precise access
- **WHEN** location authorization is denied or restricted, access is approximate, or device Location Services are off
- **THEN** Start Run stays disabled and the app identifies the reason
- **AND** the runner can navigate and configure Pacerr
- **AND** the app offers an Open Settings action for denied or approximate access where available and provides steps for device-wide settings or restrictions where applicable

#### Scenario: Relaunch after denying location access
- **WHEN** Pacerr launches with Location Services enabled and location access already denied
- **THEN** Pacerr shows a dismissible reminder with an Open iPhone Settings action once during that launch
- **AND** dismissing the reminder leaves setup and Pacerr Settings accessible with Start Run disabled
- **AND** returning from iPhone Settings in the same launch does not show the reminder again

#### Scenario: Return from iOS Settings
- **WHEN** the runner returns to Pacerr after enabling Location Services and precise access
- **THEN** Start Run becomes available and foreground location preparation begins

#### Scenario: Lose precise access during foreground preparation
- **WHEN** precise location access is lost during foreground preparation
- **THEN** preparation stops and Start Run becomes unavailable

#### Scenario: Lose precise access during a run
- **WHEN** precise location access is lost during an active run
- **THEN** location requests stop and the pace display explains which location setting must change before feedback can return
- **AND** accrued distance, elapsed time, and the ability to end the run are preserved
- **AND** the elapsed timer continues and a new segment is required after precise access returns, with no distance added across the interruption

### Requirement: Make location readiness visible

The app SHALL show a top-of-screen indicator on setup, during a run, and on the completed summary. The indicator SHALL report readiness using the availability, freshness, and horizontal accuracy of accepted fixes, distinguish idle and authorization-related limitations from searching, and communicate without requiring color.

#### Scenario: A usable location fix becomes available
- **WHEN** a fix satisfies the same location-quality policy used for run feedback and precise location is authorized
- **THEN** the visible and accessible indicator reports that GPS is ready

#### Scenario: A location fix becomes stale
- **WHEN** the most recent usable fix becomes too old to use
- **THEN** the indicator stops showing ready, even if no new location callback arrives

#### Scenario: Location is unavailable due to permissions
- **WHEN** location authorization is denied, restricted, or limited to approximate location, or device Location Services are off
- **THEN** the indicator explains the relevant limitation rather than showing ready

### Requirement: Keep preparation separate from run measurements

The app SHALL keep foreground preparation separate from run recording and SHALL NOT count, retain in a run, or transmit preparation time or location samples. With precise location access, an in-progress search SHALL NOT disable Start Run.

#### Scenario: Start after moving during preparation
- **WHEN** the runner moves before Start Run and starts a run with preparation active
- **THEN** run time and distance begin at zero and the first acceptable location at or after Start Run becomes the run's location baseline
- **AND** movement before Start Run is not added to distance or pace feedback

#### Scenario: Start while GPS is still searching
- **WHEN** a runner with precise location access taps Start Run before a usable fix is ready
- **THEN** elapsed time begins immediately and pace feedback remains visibly unavailable until an accepted distance segment is available

## MODIFIED Requirements

### Requirement: Track a continuous run
The app SHALL use the iPhone to track elapsed run time and distance during an active run without requiring an Apple Watch. While a run is active and precise location access is available, the app SHALL continue collecting usable GPS fixes, tracking elapsed time and distance, and updating pace calculations when the app is backgrounded, including when the phone is locked. The app SHALL allow background location only during an active run and SHALL disable it when the run ends.

#### Scenario: Start a phone-based run
- **WHEN** a runner starts a run on the iPhone
- **THEN** the app begins tracking elapsed time and distance using the phone

#### Scenario: Continue a run in the background
- **WHEN** the runner switches to another app during an authorized active run and continues moving with usable GPS fixes
- **THEN** elapsed time, distance, and pace calculations continue without requiring Pacerr to return to the foreground
- **AND** the same run reflects that progress when Pacerr is reopened

#### Scenario: Continue a run with the phone locked
- **WHEN** the runner locks the iPhone during an authorized active run and continues moving with usable GPS fixes
- **THEN** the app keeps tracking elapsed time, distance, and pace while the phone is locked
- **AND** unlocking and reopening Pacerr does not restart the run or discard progress made while locked

#### Scenario: Do not track in the background outside a run
- **WHEN** the runner backgrounds Pacerr or locks the phone before starting a run or after ending one
- **THEN** the app does not continue location preparation or record run metrics in the background

### Requirement: Show continuous pace gap
The app SHALL compare measured progress with the distance implied by the target pace and time since the first fix of the first accepted in-run segment. It SHALL use sample timestamps to measure segment duration, apply the same eligibility rules in foreground and background, and smooth the displayed gap.

#### Scenario: Runner is ahead
- **WHEN** the smoothed measured distance is greater than the distance implied by the target pace
- **THEN** the displayed pace gap is a positive number in the selected gap unit

#### Scenario: Runner is behind
- **WHEN** the smoothed measured distance is less than the distance implied by the target pace
- **THEN** the displayed pace gap is a negative number in the selected gap unit

#### Scenario: First pace reading after GPS acquisition
- **WHEN** GPS takes time to acquire and the first accepted in-run distance segment is covered at exactly the target pace
- **THEN** the first pace gap is zero
- **AND** the visible elapsed timer includes the time since Start Run

#### Scenario: Delayed delivery of an eligible second fix
- **WHEN** the initial fix is captured at second 1 and the second fix is captured at second 9 and delivered at second 15, and both incoming fixes and their segment meet the quality rules
- **THEN** the first pace reading uses the eight-second segment regardless of whether a timer expired readiness between the two callbacks

#### Scenario: Initial fix cannot form a valid segment
- **WHEN** the interval between an initial fix and the next eligible fix exceeds the accepted segment interval
- **THEN** pace feedback stays unavailable until a segment is accepted
- **AND** the pace clock begins at the first fix of that accepted segment

#### Scenario: GPS is interrupted after pace tracking starts
- **WHEN** GPS becomes unavailable after the first accepted distance segment and subsequently recovers
- **THEN** the pace comparison continues from its original pace start once reliable feedback resumes

### Requirement: Make pace gap glanceable
During a run with available pace feedback, the primary display SHALL show one large signed number in the selected gap unit, with a green background for a positive or zero gap and a red background for a negative gap. While a run has precise access but lacks a usable segment, the primary display SHALL show a waiting message on a neutral background. If permissions prevent pace feedback, it SHALL instead explain how to restore access.

#### Scenario: Display positive gap
- **WHEN** the displayed pace gap is positive
- **THEN** the app shows the positive value in the selected gap unit and a green background

#### Scenario: Display negative gap
- **WHEN** the displayed pace gap is negative
- **THEN** the app shows the negative value in the selected gap unit and a red background

#### Scenario: Display on target
- **WHEN** the displayed pace gap is zero
- **THEN** the app shows zero in the selected gap unit on a green background

#### Scenario: Ready GPS before the first pace reading
- **WHEN** a runner starts after warm-up and has a fresh in-run fix but no accepted in-run segment
- **THEN** the indicator shows GPS ready while the primary display shows the neutral waiting message

#### Scenario: Precise Location is disabled during a run
- **WHEN** Precise Location is off during an active run
- **THEN** the primary display explains that pace feedback requires Precise Location and offers the iPhone Settings shortcut
- **AND** when precise access returns, the display can show the waiting state until another usable segment arrives

#### Scenario: Gap unit changes while pace is unavailable
- **WHEN** the runner changes the selected gap unit before a pace reading is available
- **THEN** the first available gap uses the newly selected unit

### Requirement: Show post-run statistics
After a run ends, the app SHALL show a summary with distance in the selected distance unit, elapsed time since Start Run, average pace, and target pace. Average pace SHALL use time since the first fix of the first accepted in-run distance segment when recorded distance is positive. The app SHALL let the runner exit the summary and return to the main view.

#### Scenario: Review completed run
- **WHEN** the runner ends a run
- **THEN** the app presents the run summary with distance in the selected distance unit, elapsed time, average pace, and target pace

#### Scenario: Review a run with a delayed GPS start
- **WHEN** the runner ends a run after recording positive distance following a delay acquiring GPS
- **THEN** average pace excludes the initial time before the first fix of the first accepted segment
- **AND** elapsed time includes the delay

#### Scenario: End without a usable distance segment
- **WHEN** the runner ends the run before accepting a distance segment
- **THEN** the summary shows zero distance and reports average pace as unavailable

#### Scenario: Exit completed run view
- **WHEN** the runner exits the completed run view
- **THEN** the app returns to its main view
