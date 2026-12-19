# Automation and validation instructions

Applies to all files under `scripts/`, in addition to the repository-root `AGENTS.md`.

- Keep checks deterministic, reproducible and scoped to a documented invariant. Prefer explicit diagnostics and non-zero exit status on genuine failures.
- Validate source identifiers and relationships against authoritative repository registers; do not hard-code stale counts where a generated or parsed inventory is available.
- A structural coverage check must not be described as semantic or legal completeness.
- Avoid brittle text matching where structured parsing is practical. Explain intentional exceptions and make them reviewable.
- Add regression fixtures for previously discovered defects and negative cases that demonstrate the checker rejects invalid input.
- Keep scripts read-only against source artefacts unless mutation is the explicit purpose and documented.
- Update workflow documentation and the relevant register when checker scope or acceptance behaviour changes.
- Run the script against both valid and deliberately invalid fixtures where feasible; record the exact result.
