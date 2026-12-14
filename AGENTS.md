# Pacerr agent instructions

Use OpenSpec for every contribution that changes app code, including SwiftUI, run tracking, shared pace and rate logic, and app configuration. This applies to features, bug fixes, and refactors. Repository maintenance limited to documentation, CI, or tooling is outside this requirement.

## OpenSpec workflow

1. **Find the change.** Read the relevant requirements under `openspec/specs/` and run `openspec list`. Reuse an active change that covers the work. Otherwise, use `openspec-propose` to create a change before editing app code.
2. **Prepare the artifacts.** Follow the repository’s `spec-driven` schema in `openspec/config.yaml`. Record the scope, design, and implementation tasks. For behavior changes, write spec deltas with scenarios that describe the expected behavior. For an app refactor that preserves all requirements, use `skip_specs: true` in the change’s `.openspec.yaml` and describe the behavior the refactor preserves in the proposal.
3. **Apply the change.** Use `openspec-apply-change`. Check `openspec status --change <name> --json` and `openspec instructions apply --change <name> --json`. Read the referenced artifacts before implementing. Keep implementation and tests aligned with the tasks, and update the artifacts before implementing any material scope change. Mark tasks complete as their work and verification are finished.
4. **Verify the change.** Check the implementation against the scenarios and run the applicable checks in the [README](README.md#development). Run `openspec validate --all --strict --no-interactive` and report any verification still pending.
5. **Archive when finalizing.** When the user asks to finalize the change, use `openspec-archive-change` to sync any spec deltas into `openspec/specs/` and move the completed change into `openspec/changes/archive/`.
