## Why

Racing one past self gives a useful target; racing a small group makes a routine 5K feel like a race without needing to find another runner or run the same route. The runner should see where they stand at a glance and learn where the fastest past effort opened its lead.

## What Changes

- Add an optional local Ghost Pack mode for two to five eligible past runs from the runner's history at one selected distance.
- Add a compact in-run place such as “3rd of 6” and a matched-distance results view showing where the fastest selected ghost gained time.
- Use the same measured-distance replay foundation as race-your-past-self (#24) and reuse the split comparison approach from rematch breakdown (#32).
- Support native iPhone and phone-free Watch with the needed curves available locally (#19). Keep the usual start and live run screens unchanged when Ghost Pack is off.

## Capabilities

### New Capabilities

- `local-ghost-pack`: Pick a bounded set of comparable past efforts and race their pace curves privately, offline, with a post-run explanation of the result.

### Modified Capabilities

None.

## Impact

Touches run setup, the live pacing presentation, history-based replay, post-run splits, and Watch. No backend, route requirement, new sharing surface, public leaderboard, or application code is introduced by this proposal. Keep the replay and ranking rules portable for a future Android client.
