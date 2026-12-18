from __future__ import annotations

import re
from pathlib import Path

modules = [
    "lean/ProceduralFramework.lean",
    "lean/RuleSpecificModels.lean",
    "lean/CivilActionSequenceModels.lean",
    "lean/TrialAndRemedialModels.lean",
    "lean/CriminalAndTariffModels.lean",
    "lean/ScheduleFormCatalogue.lean",
    "lean/LocalDivisionDirectiveModels.lean",
]
declaration_pattern = re.compile(
    r"^[ \\t]*(?:(?:private|protected|noncomputable)[ \\t]+)*(def|theorem|structure|inductive|abbrev)[ \\t]+([A-Za-z0-9_]+)",
    re.MULTILINE,
)
inventory_pattern = re.compile(
    r"^- (def|theorem|structure|inductive|abbrev) ([A-Za-z0-9_]+) \\(L([0-9]+)\\)$",
    re.MULTILINE,
)

expected = {}
for module in modules:
    source = Path(module).read_text()
    for match in declaration_pattern.finditer(source):
        line = source.count("\\n", 0, match.start()) + 1
        key = (module, match.group(1), match.group(2))
        if key in expected:
            raise SystemExit(f"duplicate declaration key in source: {key}")
        expected[key] = line

inventory = Path("docs/LEAN_MODEL_PROVENANCE.md").read_text()
actual = {}
for match in inventory_pattern.finditer(inventory):
    prefix = inventory[:match.start()]
    headings = list(re.finditer(r"^### (lean/[^ ]+)", prefix, re.MULTILINE))
    if not headings:
        raise SystemExit(f"declaration without module heading: {match.group(2)}")
    module = headings[-1].group(1)
    key = (module, match.group(1), match.group(2))
    if key in actual:
        raise SystemExit(f"duplicate declaration in provenance inventory: {key}")
    actual[key] = int(match.group(3))

if set(expected) != set(actual):
    missing = sorted(set(expected) - set(actual))
    extra = sorted(set(actual) - set(expected))
    raise SystemExit(
        f"Lean provenance inventory mismatch: missing={missing[:10]}, extra={extra[:10]}, "
        f"expected={len(expected)}, actual={len(actual)}"
    )

line_mismatches = [
    (key, expected[key], actual[key])
    for key in expected
    if abs(expected[key] - actual[key]) > 1
]
if line_mismatches:
    raise SystemExit(f"Lean provenance source-line references stale: {line_mismatches[:10]}")

assert len(expected) == 1448, f"expected 1448 Lean declarations, got {len(expected)}"
print(
    f"Lean provenance inventory passed: {len(expected)} declarations across "
    f"{len(modules)} modules; declaration names/kinds exact, source line references within one line."
)
