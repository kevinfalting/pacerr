## Context

Pacer's ordinary run should still start without a partner or network. A duet is a separate, deliberately started game using the live-session foundation proposed in #26, not a second connectivity architecture.

## Goals / Non-Goals

**Goals:** Compare two individually chosen pace bands on the same timeline, produce an honest result under common network and GPS failures, and share only what the partner needs.

**Non-goals:** Same pace or route, a public leaderboard, stakes, passive discovery, continuous data sharing from regular runs, remote control of a partner's run, or guaranteed Watch-only multiplayer. The standalone solo watch experience stays intact.

## Decisions

- **Score on an agreed timeline.** Agree on a finite duration, a shared relative start, and validity/coverage rules before the countdown. Use elapsed session time rather than comparing device wall clocks. Keep each chosen band fixed for the round; restarting is the way to choose a new band for scoring.
- **Use a fixed denominator.** Partition the declared window into agreed, nonoverlapping time slots. Each is jointly valid only when both devices have usable, fresh observations for that slot and their alignment is within tolerance. Score is simultaneous in-band duration divided by the full declared duration. Valid time with either runner outside the band adds no score; invalid or missing time adds neither credit nor coverage. Example: for a 10-minute round, 6 minutes both in-band, 2 valid minutes not both in-band, and 2 minutes unknown yield 60%, with 80% measured overlap, assuming this meets the minimum. Do not show an official score if shared coverage falls below the threshold or both peers cannot agree on a final result. Early exit is explicitly incomplete, not a shorter round. Late or conflicting evidence must never silently revise a final score.
- **Minimize sharing.** Exchange only session-relative timing, transient session/control metadata and in-band/out-of-band/unknown statuses or changes needed to reconstruct them within a bounded freshness window. Do not transmit coordinates, routes, raw samples, individual pace bands, or actual speeds. Both runners explicitly accept before any status sharing. End sharing on exit, expiration, or consent withdrawal; Pacer's backend must not store runner or session data. Connectivity in #26 remains subject to its own privacy constraints and feasibility review.
- **Keep UI out of the core path.** Present the game from an optional entry, with a clear sharing preview and usable native Apple controls. An Android peer should interpret the same agreed session and results; it need not mirror the UI. Do not promise watch-only participation in the networked mode.

## Risks / Trade-offs

Strict freshness can leave a run unscored on flaky networks. Make that outcome obvious and preserve ordinary solo pacing. Gate any implementation on verifying relative alignment bounds, locked/background behavior on supported devices, and interoperable session result agreement. Tune slot width, freshness and minimum coverage during implementation and document them before launch.
