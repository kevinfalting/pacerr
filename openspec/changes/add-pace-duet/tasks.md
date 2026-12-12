## 1. Validate the session contract

- [ ] 1.1 Verify #26 can support consent, agreed relative alignment, bounded freshness and an agreed result on supported device combinations.
- [ ] 1.2 Specify slot boundaries, alignment tolerance, cutoff, coverage threshold and early-end behavior in a platform-neutral scoring contract.

## 2. Add the opt-in experience

- [ ] 2.1 Add native Apple setup and accessibility for consent, individual targets, and the shared countdown without changing regular runs.
- [ ] 2.2 Show shared in-band duration, total round duration, joint coverage and incomplete or unscored states.
- [ ] 2.3 Verify local pace remains available if the connection drops or the game ends.

## 3. Verify scoring and privacy

- [ ] 3.1 Add deterministic shared scoring fixtures for different bands, skewed clocks, slot edges, duplicates, missing and stale data, insufficient coverage, and early exit.
- [ ] 3.2 Verify consent withdrawal ends sharing, each observable peer payload excludes routes and raw pace, and no Pacer backend stores runner or session data.
- [ ] 3.3 Verify protocol compatibility across supported clients and document Apple Watch participation limits.
