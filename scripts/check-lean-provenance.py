from __future__ import annotations

import re
from collections import defaultdict
from pathlib import Path

modules = [
    "lean/SouthAfricanUniformRules.lean",
    "lean/ProceduralFramework.lean",
    "lean/RuleSpecificModels.lean",
    "lean/CivilActionSequenceModels.lean",
    "lean/TrialAndRemedialModels.lean",
    "lean/CriminalAndTariffModels.lean",
    "lean/ScheduleFormCatalogue.lean",
    "lean/LocalDivisionDirectiveModels.lean",
]
decl_re = re.compile(
    r"[ \t]*(?:(?:private|protected|noncomputable)[ \t]+)*(def|theorem|structure|inductive|abbrev)[ \t]+([A-Za-z0-9_]+)"
)
row_re = re.compile(r"^- (def|theorem|structure|inductive|abbrev) ([A-Za-z0-9_]+) \(L([0-9]+)\)$")

expected = defaultdict(list)
for module in modules:
    for line_number, line in enumerate(Path(module).read_text().splitlines(), 1):
        match = decl_re.match(line)
        if match:
            expected[(module, match.group(1), match.group(2))].append(line_number)

inventory = Path("docs/LEAN_MODEL_PROVENANCE.md").read_text().splitlines()
for index, line in enumerate(inventory):
    if line.startswith("### ") and re.search(r"\bRules?\s+\d", line):
        source_block = "\n".join(inventory[index + 1:index + 5])
        if "**Rule/source references:**" not in source_block or "](" not in source_block:
            raise SystemExit(f"Rule-specific provenance group lacks source link: {line}")
actual = defaultdict(list)
current_module = None
for line in inventory:
    if line.startswith("### lean/"):
        current_module = line[4:].split(" — ", 1)[0]
        continue
    match = row_re.match(line)
    if match:
        if current_module is None:
            raise SystemExit(f"declaration without module heading: {line}")
        actual[(current_module, match.group(1), match.group(2))].append(int(match.group(3)))

if set(expected) != set(actual):
    missing = sorted(set(expected) - set(actual))
    extra = sorted(set(actual) - set(expected))
    raise SystemExit(
        f"Lean provenance inventory mismatch: missing={missing[:10]}, extra={extra[:10]}, "
        f"source keys={len(expected)}, inventory keys={len(actual)}"
    )

for key in expected:
    source_lines = sorted(expected[key])
    inventory_lines = sorted(actual[key])
    if len(source_lines) != len(inventory_lines):
        raise SystemExit(
            f"declaration count mismatch for {key}: source={len(source_lines)}, "
            f"inventory={len(inventory_lines)}"
        )
    for source_line, inventory_line in zip(source_lines, inventory_lines):
        if abs(source_line - inventory_line) > 1:
            raise SystemExit(
                f"stale source line for {key}: source={source_line}, inventory={inventory_line}"
            )

total = sum(len(lines) for lines in expected.values())
size_line = next((line for line in inventory if line.startswith("**Inventory size:**")), None)
if size_line is None:
    raise SystemExit("provenance inventory is missing its declared inventory size")
size_match = re.search(r"\*\*Inventory size:\*\* (\d+) declarations", size_line)
if size_match is None or int(size_match.group(1)) != total:
    raise SystemExit(f"declared provenance inventory size does not match Lean tree: declared={size_match.group(1) if size_match else 'missing'}, actual={total}")
print(
    f"Lean provenance inventory passed: {total} declarations across {len(modules)} modules; "
    "declaration kinds/names/counts exact."
)
