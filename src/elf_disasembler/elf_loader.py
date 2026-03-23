"""
ELF file loader using pyelftools.
Parses ELF headers, extracts executable sections, and reads the symbol table.
"""
from __future__ import annotations

from dataclasses import dataclass, field
from typing import Optional

from elftools.elf.elffile import ELFFile
from elftools.elf.sections import SymbolTableSection
from elftools.elf.enums import ENUM_E_MACHINE

# ELF machine type values
EM_RISCV = 243
EM_MSP430 = 105
EM_MSP430_OLD = 0x1059  # non-standard value sometimes used

@dataclass
class ElfSection:
    name: str
    vaddr: int
    data: bytes

@dataclass
class ElfInfo:
    arch: str               # 'riscvi', 'riscvim', or 'msp430'
    bits: int               # 16, 32, or 64
    little_endian: bool
    sections: list[ElfSection] = field(default_factory=list)
    symbols: dict[int, str] = field(default_factory=dict)  # addr -> name


def _detect_arch(elf: ELFFile) -> tuple[str, int]:
    """Auto-detect architecture from ELF header."""
    machine = elf.header["e_machine"]
    bits = elf.elfclass

    if machine == "EM_RISCV":
        # Default to IM (includes multiply); caller can override to riscvi
        return "riscvim", bits
    if machine in ("EM_MSP430", "EM_MSP430_OLD") or elf.header["e_machine"] in (EM_MSP430, EM_MSP430_OLD):
        return "msp430", 16

    # Fallback: check numeric value
    e_machine_val = elf.header["e_machine"]
    if isinstance(e_machine_val, int):
        if e_machine_val == EM_RISCV:
            return "riscvim", bits
        if e_machine_val in (EM_MSP430, EM_MSP430_OLD):
            return "msp430", 16

    raise ValueError(
        f"Unsupported ELF machine type: {elf.header['e_machine']}. "
        "Use --arch to specify: riscvi, riscvim, or msp430."
    )


def load_elf(path: str, arch_override: Optional[str] = None) -> ElfInfo:
    """
    Load an ELF file and return its architecture info, executable sections,
    and symbol table.

    Parameters
    ----------
    path:
        Path to the ELF binary.
    arch_override:
        One of 'riscvi', 'riscvim', 'msp430'. If None, auto-detected from
        the ELF header.
    """
    with open(path, "rb") as f:
        elf = ELFFile(f)

        if arch_override:
            arch = arch_override.lower()
            if arch not in ("riscvi", "riscvim", "msp430"):
                raise ValueError(f"Unknown arch '{arch}'. Choose: riscvi, riscvim, msp430")
            bits = 16 if arch == "msp430" else elf.elfclass
        else:
            arch, bits = _detect_arch(elf)

        little_endian = elf.little_endian

        # Collect executable sections (SHF_EXECINSTR = 0x4)
        SHF_EXECINSTR = 0x4
        sections: list[ElfSection] = []
        for section in elf.iter_sections():
            if section["sh_flags"] & SHF_EXECINSTR and section["sh_size"] > 0:
                sections.append(
                    ElfSection(
                        name=section.name,
                        vaddr=section["sh_addr"],
                        data=section.data(),
                    )
                )

        # If no sections have SHF_EXECINSTR (stripped / flat binary scenario),
        # fall back to sections whose name suggests code.
        if not sections:
            for section in elf.iter_sections():
                if section.name in (".text", "text", ".init", ".fini") and section["sh_size"] > 0:
                    sections.append(
                        ElfSection(
                            name=section.name,
                            vaddr=section["sh_addr"],
                            data=section.data(),
                        )
                    )

        # Last resort: scan PT_LOAD program headers with PF_X (execute) flag.
        # This handles stripped binaries that have no section headers at all.
        if not sections and elf.num_segments() > 0:
            PF_X = 0x1
            for seg in elf.iter_segments():
                if seg.header.p_type == "PT_LOAD" and (seg.header.p_flags & PF_X):
                    sections.append(
                        ElfSection(
                            name=f"seg_{seg.header.p_vaddr:08x}",
                            vaddr=seg.header.p_vaddr,
                            data=seg.data(),
                        )
                    )

        # Build symbol table: address -> name (prefer function symbols)
        symbols: dict[int, str] = {}
        for section in elf.iter_sections():
            if isinstance(section, SymbolTableSection):
                for sym in section.iter_symbols():
                    addr = sym["st_value"]
                    name = sym.name
                    if addr == 0 or not name:
                        continue
                    # For RISC-V, function symbols with odd addresses are Thumb-like;
                    # clear LSB for display but keep original for lookup
                    symbols[addr & ~1] = name

        return ElfInfo(
            arch=arch,
            bits=bits,
            little_endian=little_endian,
            sections=sections,
            symbols=symbols,
        )
