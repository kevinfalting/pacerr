## MODIFIED Requirements

### Requirement: Make pace gap glanceable
With pace feedback available, the primary display SHALL show the large signed gap in the selected unit and an accessible Ahead, On target, or Behind label that does not rely on color. The label SHALL use distinct entry and exit thresholds without altering the numeric gap. When pace is unavailable, the display SHALL replace the number and label with a neutral message appropriate to the current availability, including recovery guidance if permissions are missing.

#### Scenario: Display positive gap
- **WHEN** an available smoothed gap reaches the Ahead threshold
- **THEN** the app shows the positive value in the selected gap unit and identifies it as Ahead in text and through assistive technology

#### Scenario: Display negative gap
- **WHEN** an available smoothed gap reaches the Behind threshold
- **THEN** the app shows the negative value in the selected gap unit and identifies it as Behind in text and through assistive technology

#### Scenario: Display on target
- **WHEN** the available smoothed gap is zero or returns within the exit threshold for the previous Ahead or Behind status
- **THEN** the app shows the current numeric gap and identifies the status as On target

#### Scenario: Small fluctuations near target
- **WHEN** the status is On target and successive available gaps vary around zero without reaching either departure threshold
- **THEN** the status stays On target as the signed value updates

#### Scenario: Small fluctuations near a status threshold
- **WHEN** the runner is Ahead or Behind and the gap moves back across that status's entry threshold but has not reached its exit threshold
- **THEN** the status does not flip as successive readings cross the entry threshold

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

#### Scenario: Gap unit changes while pace is available
- **WHEN** the runner changes only the selected gap unit during an active run with available pace feedback
- **THEN** the displayed gap reformats without changing the qualitative status or underlying gap

#### Scenario: Read pace status with accessibility settings
- **WHEN** the runner views an available pace gap at the largest supported Dynamic Type size or focuses it using VoiceOver
- **THEN** the qualitative status and signed gap are readable without relying on color
- **AND** the app does not generate a spoken announcement for every pace update
