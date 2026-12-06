## Why

A live ghost gap shows who is ahead now, but does not explain where the runner gained or lost time. A post-run comparison should show those differences across equal distances even when the two runs followed different routes.

## What Changes

- Add a Rematch Splits view to the completed results for a run with a selected ghost. Compare times over matching distance intervals and show where time was gained or lost.
- Offer one-mile and one-kilometer splits, with explicit split length and readable comparison labels. Keep this distinct from the live equal-time distance gap.
- Mark intervals unavailable when the measurements do not support a fair comparison. Keep the normal results intact when there is no usable breakdown.

## Capabilities

### New Capabilities
- `ghost-rematch-splits`: Post-run time comparison over matched distance intervals.

### Modified Capabilities
- None.

## Impact

Uses private saved measurement timelines from #9 and the frozen ghost reference from #24, including compatible route-free ghosts from #25. No new route sharing, training plans, or paid-tier enforcement. Review separately from those proposals. The iPhone gets the detailed view; Watch presentation is considered in the design.
