## Context

The basic pacer stays the default. Treat a pack as an optional challenge built on the elapsed-time versus cumulative measured-distance projection proposed in #24, not a second GPS tracker. Treat the #32 split work as a dependency for reuse where it is available; this proposal defines the behavior independently.

## Goals / Non-Goals

- Goals: a two-to-five-ghost challenge, reliable place at a glance, and a short explanation after the run. All comparison must work offline without route identity.
- Non-goals: file sharing, real-time opponents, public leaderboards, geographic matching, a new backend, an exhaustive pack chart on Watch, or changing ordinary pacing.

## Decisions

1. **Compare one fixed finish distance.** The runner chooses a common distance, then selects past runs that have an evidenced crossing of that distance. A longer source run can qualify, but only its prefix through that crossing contributes; never compare a 5K against a 10K's total time. Reject sources whose observed distance or coverage cannot establish that crossing. Use explicit comparison units and one shared elapsed-time policy (including pause handling); do not silently compare incompatible sessions.
2. **Rank covered progress, then evidenced finish time.** Before finishing, compare measured cumulative distance at the same race elapsed time. Completed entries hold at the target and stay ahead of unfinished entries. Among finished entries, earlier evidenced crossing wins. Use consistent quantization across platforms and competition rank: one plus the count strictly ahead. Equal values share place, with a stable local ID only for list order. Display ties explicitly. Final rank freezes at the runner's evidenced finish using ghost finish times; a run ended short has no final placing.
3. **Do not fill gaps to manufacture a place.** Follow #24's coverage rules, preserving observed pauses and gaps instead of projecting an unsupported advance. If an unavailable comparison could change the place or tie, show it as unavailable rather than silently dropping a competitor. Keep the known denominator fixed throughout the run. A known finish can establish ordering even when progress in an earlier segment is unavailable.
4. **Explain the fastest ghost's lead in distance space.** Choose the ghost with the earliest crossing of the common finish, using stable order to resolve equivalent ghosts for display. Compare elapsed time at shared split boundaries. Report the greatest increase in the ghost's lead over a supported split (or say there was no gain); omit unsupported splits. No claim about where on a route it happened.
5. **Keep Watch and privacy simple.** The Watch may prepare or use a pack when the complete chosen pack is present locally, including phone-free runs; otherwise ordinary runs remain available. Keep live Watch UI to one place readout. Phone and Watch use native surfaces and retain only local comparison data already needed for history or the selected session. This feature needs neither sharing nor paid entitlement.

## Risks / Trade-offs

- No trustworthy place during some GPS or history gaps → prefer an explicit unavailable state to an apparently exact rank.
- Too much live information → opt-in challenge only, one compact readout, breakdown after stopping.
- Heterogeneous runs can still reflect different terrain and conditions → compare elapsed performance at the selected distance, not route equivalence; label the common distance.
- Unavailable history on Watch → show a clear unavailable reason and allow an ordinary run without waiting for a phone.
