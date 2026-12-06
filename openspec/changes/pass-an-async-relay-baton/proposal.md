## Why

Friends should be able to run toward a team goal on their own routes and schedules without sharing precise locations or having to stay connected to each other.

## What Changes

- Configure a small, ordered relay with a team distance and time goal. Complete and confirm one leg, then pass a route-free baton file to the next runner.
- Show cumulative recorded distance, running time, and the gap to goal without including the time between handoffs.
- Keep relay traffic out of Pacerr infrastructure. Use an explicit file handoff, offline import and a clear explanation of what gets shared.

## Capabilities

### New Capabilities

- `async-relay-baton`: Optional relay creation, local leg contribution and explicit route-free handoff.

### Modified Capabilities

- None.

## Impact

Adds an opt-in relay setup and versioned file format. Does not change the default run screen, add accounts or a global leaderboard, or extend the ghost file (#25) or live running session (#26). No app code in this proposal.
