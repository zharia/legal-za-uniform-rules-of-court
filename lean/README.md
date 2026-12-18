# Lean formalisation — South African Uniform Rules of Court

This project formalises source-derived procedural concepts from
[Uniform-Rules-of-Court.md](../Uniform-Rules-of-Court.md).

## Scope

The initial formal core encodes Rule 1's central definitions and machine-checkable
invariants:

- action versus application and their initiating processes;
- combined summons and annexed particulars;
- court-day exclusions;
- registrar and sheriff role inclusions;
- the conjunctive definition of delivery (service on every party **and** filing
  the original with the registrar);
- rule and Schedule identifiers for traceability.

The formalisation is deliberately conservative. It does not claim to encode all
71 Rules, every subrule, external legislation, amendment history, or case law.
A theorem is only as authoritative as the source proposition it formalises.

## Build

Requires Lean 4 and Lake.

```sh
lake build
```

## Source authority

The repository's supplied consolidation states that it is updated to
4 July 2025 and was last reviewed for updates on 30 May 2025. See the source
document for provenance and limitations.
