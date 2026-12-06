## MODIFIED Requirements

### Requirement: Make pace gap glanceable
During a run with available pace feedback, the primary display SHALL show one large signed number in the selected gap unit and a short visible status that indicates Ahead, On target, or Behind. These statuses SHALL describe the smoothed distance gap against the selected pace target and SHALL be available to assistive technology without requiring color. Status SHALL use distinct entry and exit thresholds around the target to resist small fluctuations while still responding when the gap crosses a departure threshold. The sign and magnitude of the numeric gap SHALL remain independent of that qualitative tolerance. While precise access is available but pace feedback is unavailable, the primary display SHALL show a neutral waiting message without a pace status or numeric gap. If permissions prevent feedback, it SHALL instead explain how to restore access.

#### Scenario: Display a clearly positive gap
- **WHEN** an available smoothed gap reaches the Ahead threshold
- **THEN** the app shows the positive value in the selected gap unit and identifies it as Ahead in text and through assistive technology

#### Scenario: Display a clearly negative gap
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
