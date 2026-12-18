# Lean formalisation — South African Uniform Rules of Court

This project formalises source-derived procedural concepts from
[Uniform-Rules-of-Court.md](../Uniform-Rules-of-Court.md).

## Progress and coverage

See [FORMALISATION_PROGRESS.md](../FORMALISATION_PROGRESS.md) for the completed
work, current coverage, known limitations and the detailed outstanding-work
ledger. The current executable core is
[`SouthAfricanUniformRules.lean`](SouthAfricanUniformRules.lean).

The current formalisation covers Rule 1's foundational vocabulary and selected
propositions from Rules 2–6. It is not a complete formalisation of Rules 1–71
or either Schedule.

## Build

Requires the Lean 4 toolchain specified in the repository's `lean-toolchain`.

```sh
lake update
lake build
```

## Source authority

The supplied consolidation states that it is updated to 4 July 2025 and was
last reviewed for updates on 30 May 2025. The Lean model represents that
supplied source version; it does not silently incorporate later amendments,
external statutes or case law.

A successful build verifies Lean elaboration only. It does not, by itself,
establish legal correctness or completeness.
