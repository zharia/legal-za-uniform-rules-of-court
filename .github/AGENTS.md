# CI workflow instructions

Applies to files under `.github/`, in addition to the repository-root `AGENTS.md`.

- CI must validate the actual repository invariants: Lean compilation, unfinished-proof/axiom policy, provenance, source/register consistency, site build and browser acceptance as applicable.
- Keep workflows deterministic and avoid redundant jobs or checks unrelated to the changed scope.
- Do not weaken or bypass a failing check merely to obtain a green run. If a check is genuinely inapplicable, document the reason and retain the relevant acceptance requirement elsewhere.
- Distinguish queued, in-progress, cancelled, failed and successful runs. A workflow is evidence only for the commit it tested.
- Ensure diagnostic output identifies the failing file, declaration, inventory item or browser journey.
- Keep automated checks clearly separate from human page-image proofreading, accessibility acceptance and independent legal-practitioner review.
- Update README and task registers when workflow coverage or required validation changes.
- Before changing a workflow, identify the milestone exit criterion it supports in `docs/COMPLETION_MILESTONE_PLAN.md`; record the exact invariant and which artefacts/paths it validates.
- A green workflow is evidence only for the tested commit and only for the invariant actually checked. It cannot close primary-source proofreading, the full M0 circuit/seat inventory, practitioner review or human accessibility tasks.
- Keep M9 candidate validation separate from A1–A8 audit validation; the audit must inspect the frozen candidate and subsequent audit-fix commits without rewriting the historical candidate evidence.
