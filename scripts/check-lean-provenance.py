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
    r"^\\s*(?:(?:private|protected|noncomputable)\\s+)*(def|theorem|structure|inductive|abbrev)\\s+([A-Za-z0-9_]+)",
    re.MULTILINE,
)
inventory_pattern = re.compile(
    r"^- (def|theorem|structure|inductive|abbrev) ([A-Za-z0-9_]+) \\(L([0-9]+)\\)$",
    re.MULTILINE,
)

expected = set()
for module in modules:
    text = Path(module).read_text()
    for match in declaration_pattern.finditer(text):
        line = text.count("\\n", 0, match.start()) + 1
        expected.add(f"{module}|{match.group(1)}|{match.group(2)}|{line}")

inventory = Path("docs/LEAN_MODEL_PROVENANCE.md").read_text()
actual = set()
for module in modules:
    section = re.search(
        rf"### {re.escape(module)} — ([^\\n]+)(.*?)(?=\\n### |\\Z)",
        inventory,
        re.DOTALL,
    )
    # The generated inventory groups by section, so declaration rows may occur
    # in multiple section blocks for the same module. Validate globally below.
    if section is None:
        raise SystemExit(f"missing module inventory: {module}")

for match in inventory_pattern.finditer(inventory):
    # Each declaration line is within a module/section group. Resolve the
    # module from the nearest preceding group heading.
    prefix = inventory[:match.start()]
    headings = list(re.finditer(r"^### (lean/[^ ]+)", prefix, re.MULTILINE))
    if not headings:
        raise SystemExit(f"declaration without module heading: {match.group(2)}")
    module = headings[-1].group(1)
    actual.add(f"{module}|{match.group(1)}|{match.group(2)}|{match.group(3)}")

if expected != actual:
    missing = sorted(expected - actual)
    extra = sorted(actual - expected)
    raise SystemExit(
        f"Lean provenance inventory mismatch: missing={missing[:10]}, extra={extra[:10]}, "
        f"expected={len(expected)}, actual={len(actual)}"
    )

assert len(expected) == 1448, f"expected 1448 Lean declarations, got {len(expected)}"
print(f"Lean provenance inventory passed: {len(expected)} declarations across {len(modules)} modules.")
