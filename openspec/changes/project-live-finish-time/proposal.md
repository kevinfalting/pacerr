## Why

A pace gap is useful, but a runner with a specific distance goal also needs to know what today's pace would mean at the finish and what pace would still hit a time goal.

## What Changes

- Add optional finish-distance context and an optional target finish duration. Existing pace and speed setup continue to work without a finish goal.
- During a run, show projected total elapsed time when recent measured pace is trustworthy and the pace needed from here when a time goal is set.
- Keep the feature free on iPhone and adapt it to the Apple Watch without requiring a phone, internet connection, or account.

## Capabilities

### New Capabilities

- `live-finish-projection`: Optional finish-distance and duration context, with honest live time and remaining-pace feedback.

### Modified Capabilities

- None.

## Impact

Complements the optional setup helper in #22, which derives a starting target but does not project a finish. Reuse compatible goal inputs without requiring that helper or changing the pace target behind the runner's back. This draft does not implement planned splits, race scoring, subscriptions, or automatic stopping.
