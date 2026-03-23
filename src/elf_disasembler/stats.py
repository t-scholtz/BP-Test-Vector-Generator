"""
ISA coverage statistics.

Computes the percentage of the canonical ISA that appears in a binary,
broken down by mnemonic frequency.  Canonical sets live in arch_defs so
this module stays arch-agnostic.
"""
from __future__ import annotations

from collections import Counter

from data_classes.instruction import Instruction


def _canonical_and_pseudo(arch: str) -> tuple[frozenset[str], frozenset[str]]:
    if arch in ("riscvi", "riscvim"):
        from arch_defs.riscv.info import canonical_set, pseudo_set
        return canonical_set(arch), pseudo_set()
    if arch == "msp430":
        from arch_defs.msp430.info import canonical_set
        return canonical_set(), frozenset()
    return frozenset(), frozenset()


def compute_coverage(instructions: list[Instruction], arch: str) -> dict:
    """
    Returns a dict with:
        arch, total, canonical_size,
        canonical_used (set), canonical_unused (set), pseudo_used (set),
        counts (Counter of mnemonic → count), coverage_pct (float)
    """
    canonical, pseudos = _canonical_and_pseudo(arch)
    counts: Counter[str] = Counter(
        i.mnemonic.lower() for i in instructions if i.mnemonic
    )
    total = sum(counts.values())

    canonical_used   = frozenset(m for m in counts if m in canonical)
    canonical_unused = canonical - canonical_used
    pseudo_used      = frozenset(m for m in counts if m in pseudos)

    coverage_pct = (
        len(canonical_used) / len(canonical) * 100 if canonical else 0.0
    )

    return dict(
        arch=arch,
        total=total,
        canonical_size=len(canonical),
        canonical_used=canonical_used,
        canonical_unused=canonical_unused,
        pseudo_used=pseudo_used,
        counts=counts,
        coverage_pct=coverage_pct,
    )


def write_stats(coverage: dict, source_path: str, output_path: str) -> None:
    """Write an ISA coverage report to *output_path*."""
    c = coverage
    out: list[str] = []

    out.append("ISA Coverage Report")
    out.append("=" * 50)
    out.append(f"Source      : {source_path}")
    out.append(f"Architecture: {c['arch']}")
    out.append(f"Instructions: {c['total']}")
    out.append(
        f"Canonical   : {len(c['canonical_used'])} / {c['canonical_size']}"
        f"  ({c['coverage_pct']:.1f}%)"
    )
    if c["pseudo_used"]:
        out.append(f"Pseudos used: {len(c['pseudo_used'])}  "
                   f"({', '.join(sorted(c['pseudo_used']))})")
    out.append("")

    out.append("Instruction frequency  [C]=canonical  [P]=pseudo:")
    for mnem, cnt in c["counts"].most_common():
        if mnem in c["canonical_used"]:
            tag = " [C]"
        elif mnem in c["pseudo_used"]:
            tag = " [P]"
        else:
            tag = ""
        pct = cnt / c["total"] * 100 if c["total"] else 0.0
        out.append(f"  {mnem:<14} {cnt:4d}  ({pct:5.1f}%){tag}")
    out.append("")

    unused = sorted(c["canonical_unused"])
    out.append(f"Canonical instructions NOT seen ({len(unused)}):")
    if unused:
        # 8 per row
        for i in range(0, len(unused), 8):
            out.append("  " + "  ".join(unused[i : i + 8]))
    else:
        out.append("  (full ISA coverage)")

    with open(output_path, "w") as f:
        f.write("\n".join(out) + "\n")
