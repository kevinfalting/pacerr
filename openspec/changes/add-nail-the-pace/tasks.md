## 1. Challenge model and scoring

- [ ] Define explicit setup, ordered checkpoint schedule, canonical measurement units, immutable challenge metadata, and scoring ruleset version.
- [ ] Compute each split from qualifying boundary measurements and expose coverage and no-score reasons.
- [ ] Test exact pace, offset errors that cancel in finish time, incomplete and early-ended sessions, gaps, pause timing, rounding, ties, and comparability.

## 2. Native optional challenge

- [ ] Add opt-in setup and concise personal results without changing default run screens.
- [ ] Design and test a compact phone-free watch setup and results flow, with native controls and no network dependency.
- [ ] Document optional trusted track checkpoint integration without making #28 a prerequisite.

## 3. Privacy and regression

- [ ] Verify offline setup, execution, and results, and that no data is transmitted for this challenge.
- [ ] Verify a standard run never exposes challenge prompts or scoring.
