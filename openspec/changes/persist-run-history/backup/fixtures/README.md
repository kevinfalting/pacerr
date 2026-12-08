# Run history v1 fixtures

All sample coordinates are synthetic.

- `timer-only.json`: Valid. Two run events, zero GPS observations, no target. Travel distance is zero and average pace is unavailable.
- `measured-with-events.json`: Valid. Initial 9:00/mi, changed to 9:30/mi at second 5. A fix captured at second 4 is delivered at second 5, after the edit in sequence order. Includes a missing accuracy value, pause/resume, and location loss/restoration. Do not assert fixed calculated distance or pace across algorithm versions; require live/replay parity under each version.
- `invalid-duplicate-sequence.json`: Structurally valid JSON but invalid at import. A GPS observation and a target change both claim sequence 2. Reject the file without changing local history.
