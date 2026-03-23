"""
Instruction frequency and register usage analyser.

Three levels of analysis, all purely static (no tracing — every instruction
in every executable section is assumed to execute at least once):

1. Raw instruction frequency
   - Count of each mnemonic
   - % of total instruction stream
   - ISA coverage: unique canonical mnemonics seen / total in ISA
   - Unique instruction instances: distinct (mnemonic + full operand string)
     combinations, so "add a0,a1,a2" and "add a0,a1,a3" count separately

2. Register usage
   - Per-register read count, write count, total appearances
   - As % of total instruction operand slots

3. Register-pair / operand-pattern analysis
   - Most common (mnemonic, operand_register_pattern) tuples
   - Most common (src_reg → dst_reg) transfer pairs across all instructions
"""
from __future__ import annotations

from collections import Counter, defaultdict
from dataclasses import dataclass, field

from isa_tables import canonical_set, pseudo_set, normalise_mnemonic


# ---------------------------------------------------------------------------
# Result dataclasses
# ---------------------------------------------------------------------------
@dataclass
class MnemonicEntry:
    mnemonic: str
    count: int
    pct_total: float        # % of total instruction count
    is_canonical: bool      # appears in the canonical ISA set
    is_pseudo: bool         # known pseudo / alias


@dataclass
class InstanceEntry:
    """A unique (mnemonic + full operand string) combination."""
    signature: str      # e.g. "addi sp, sp, -16"
    mnemonic: str
    op_str: str
    count: int
    pct_total: float    # % of total instruction count


@dataclass
class FrequencyResult:
    arch: str
    total_instructions: int
    canonical_isa_size: int             # total mnemonics in the canonical ISA set
    canonical_mnemonics_used: int       # how many canonical mnemonics are seen
    isa_coverage_pct: float             # canonical_used / canonical_size * 100
    entries: list[MnemonicEntry]        # sorted by count desc
    unused_canonical: list[str]         # canonical mnemonics NOT seen in the binary
    unique_instances: int               # distinct (mnemonic, op_str) combinations
    instance_entries: list[InstanceEntry]  # sorted by count desc


@dataclass
class RegisterEntry:
    name: str
    reads: int
    writes: int

    @property
    def total(self) -> int:
        return self.reads + self.writes


@dataclass
class RegisterResult:
    entries: list[RegisterEntry]        # sorted by total desc
    total_reg_reads: int
    total_reg_writes: int


@dataclass
class PairEntry:
    pattern: str          # e.g. "addi  sp, sp" or "lw  a0 ← sp"
    mnemonic: str
    operands: tuple        # register names tuple
    count: int
    pct_total: float       # % of total instructions


@dataclass
class PairResult:
    # Top (mnemonic + register pattern) tuples
    mnemonic_patterns: list[PairEntry]
    # Top (src_reg → dst_reg) transfers regardless of mnemonic
    transfer_pairs: list[PairEntry]


@dataclass
class AnalysisResult:
    frequency: FrequencyResult
    registers: RegisterResult
    pairs: PairResult


# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------
def _reg_list_from_operands(operands) -> list[str]:
    """
    Extract register names from a Capstone or msp430_decoder operand list.
    Works for both architectures by duck-typing the operand objects.
    """
    regs: list[str] = []
    for op in operands:
        # Capstone RISC-V operand: op.type == capstone.CS_OP_REG → op.reg (int)
        # msp430_decoder Operand: has .reg attribute (string or None)
        if hasattr(op, "reg") and isinstance(op.reg, str):
            if op.reg:
                regs.append(op.reg)
        elif hasattr(op, "type"):
            try:
                import capstone
                if op.type == capstone.CS_OP_REG:
                    # op.reg is an int — we can't call reg_name here without the Cs object
                    # but we have already stored string names in regs_read/regs_write
                    pass
            except Exception:
                pass
    return regs


# ---------------------------------------------------------------------------
# Core analyser
# ---------------------------------------------------------------------------
def analyse(instructions: list, arch: str) -> AnalysisResult:
    """
    Run all three analysis passes over *instructions* and return a combined
    AnalysisResult.

    Parameters
    ----------
    instructions:
        Output of disassembler.disassemble() — any mix of Instruction objects
        that expose .mnemonic, .regs_read, .regs_write, .operands.
    arch:
        Architecture string: 'riscvi', 'riscvim', or 'msp430'.
    """
    canonical = canonical_set(arch)
    pseudo    = pseudo_set(arch)

    total = len(instructions)

    # ----------------------------------------------------------------
    # Pass 1: mnemonic frequency + unique-instance counting
    # ----------------------------------------------------------------
    mnemonic_counts: Counter[str] = Counter()
    # Key: (mnemonic, op_str) — counts distinct instruction signatures
    instance_counts: Counter[tuple[str, str]] = Counter()

    for insn in instructions:
        mnem = insn.mnemonic.lower()
        mnemonic_counts[mnem] += 1
        instance_counts[(mnem, insn.op_str)] += 1

    # Build mnemonic entries
    canonical_seen: set[str] = set()
    entries: list[MnemonicEntry] = []
    for mnem, count in mnemonic_counts.most_common():
        base = normalise_mnemonic(mnem, arch)
        is_can = base in canonical
        is_pse = base in pseudo or mnem in pseudo
        if is_can:
            canonical_seen.add(base)
        entries.append(MnemonicEntry(
            mnemonic=mnem,
            count=count,
            pct_total=(count / total * 100) if total else 0.0,
            is_canonical=is_can,
            is_pseudo=is_pse,
        ))

    # Build instance entries
    instance_entries: list[InstanceEntry] = []
    for (mnem, op_str), count in instance_counts.most_common():
        sig = f"{mnem} {op_str}".strip()
        instance_entries.append(InstanceEntry(
            signature=sig,
            mnemonic=mnem,
            op_str=op_str,
            count=count,
            pct_total=(count / total * 100) if total else 0.0,
        ))

    unused_canonical = sorted(canonical - canonical_seen)
    isa_cov = (len(canonical_seen) / len(canonical) * 100) if canonical else 0.0

    freq_result = FrequencyResult(
        arch=arch,
        total_instructions=total,
        canonical_isa_size=len(canonical),
        canonical_mnemonics_used=len(canonical_seen),
        isa_coverage_pct=isa_cov,
        entries=entries,
        unused_canonical=unused_canonical,
        unique_instances=len(instance_counts),
        instance_entries=instance_entries,
    )

    # ----------------------------------------------------------------
    # Pass 2: register usage
    # ----------------------------------------------------------------
    reg_reads:  Counter[str] = Counter()
    reg_writes: Counter[str] = Counter()

    for insn in instructions:
        for r in insn.regs_read:
            if r:
                reg_reads[r] += 1
        for r in insn.regs_write:
            if r:
                reg_writes[r] += 1

    all_regs = sorted(set(reg_reads) | set(reg_writes))
    reg_entries = sorted(
        [
            RegisterEntry(
                name=r,
                reads=reg_reads.get(r, 0),
                writes=reg_writes.get(r, 0),
            )
            for r in all_regs
        ],
        key=lambda e: e.total,
        reverse=True,
    )

    reg_result = RegisterResult(
        entries=reg_entries,
        total_reg_reads=sum(reg_reads.values()),
        total_reg_writes=sum(reg_writes.values()),
    )

    # ----------------------------------------------------------------
    # Pass 3: register-pair / pattern analysis
    # ----------------------------------------------------------------
    # (a) (mnemonic, register_tuple) patterns
    pattern_counts: Counter[tuple] = Counter()
    # (b) (src_reg, dst_reg) transfer pairs
    transfer_counts: Counter[tuple[str, str]] = Counter()

    for insn in instructions:
        mnem = insn.mnemonic.lower()
        rr = [r for r in insn.regs_read  if r]
        rw = [r for r in insn.regs_write if r]
        all_op_regs = tuple(dict.fromkeys(rr + rw))   # unique, ordered

        if all_op_regs:
            pattern_counts[(mnem, all_op_regs)] += 1

        # src → dst transfers: pair every read register with every written register
        for src in rr:
            for dst in rw:
                if src != dst:
                    transfer_counts[(src, dst)] += 1

    pattern_entries: list[PairEntry] = []
    for (mnem, reg_tuple), count in pattern_counts.most_common(50):
        reg_str = ", ".join(reg_tuple)
        pattern_entries.append(PairEntry(
            pattern=f"{mnem:<8} {reg_str}",
            mnemonic=mnem,
            operands=reg_tuple,
            count=count,
            pct_total=(count / total * 100) if total else 0.0,
        ))

    transfer_entries: list[PairEntry] = []
    total_transfers = sum(transfer_counts.values())
    for (src, dst), count in transfer_counts.most_common(30):
        transfer_entries.append(PairEntry(
            pattern=f"{src} → {dst}",
            mnemonic="",
            operands=(src, dst),
            count=count,
            pct_total=(count / total_transfers * 100) if total_transfers else 0.0,
        ))

    pair_result = PairResult(
        mnemonic_patterns=pattern_entries,
        transfer_pairs=transfer_entries,
    )

    return AnalysisResult(
        frequency=freq_result,
        registers=reg_result,
        pairs=pair_result,
    )
