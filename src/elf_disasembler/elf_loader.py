"""
ELF file loader using pyelftools.
Parses ELF headers, extracts executable sections, data sections,
and reads the symbol table.
"""
from __future__ import annotations

from dataclasses import dataclass, field
from typing import Optional

from elftools.elf.elffile import ELFFile
from elftools.elf.sections import SymbolTableSection

# ELF machine type values
EM_RISCV = 243
EM_MSP430 = 105
EM_MSP430_OLD = 0x1059  # non-standard value sometimes used


@dataclass
class ElfSection:
    name: str
    vaddr: int
    data: bytes
    size: int = 0       # sh_size — needed for .bss which has no data bytes


@dataclass
class ElfInfo:
    arch: str               # 'riscvi', 'riscvim', or 'msp430'
    bits: int               # 16, 32, or 64
    little_endian: bool
    sections: list[ElfSection] = field(default_factory=list)       # executable
    data_sections: list[ElfSection] = field(default_factory=list)  # .data/.rodata/.bss
    symbols: dict[int, str] = field(default_factory=dict)          # addr -> name
    global_syms: set[int] = field(default_factory=set)             # addrs of GLOBAL/WEAK syms


def _detect_arch(elf: ELFFile) -> tuple[str, int]:
    """Auto-detect architecture from ELF header."""
    machine = elf.header["e_machine"]
    bits = elf.elfclass

    if machine == "EM_RISCV":
        return "riscvim", bits
    if machine in ("EM_MSP430", "EM_MSP430_OLD") or elf.header["e_machine"] in (EM_MSP430, EM_MSP430_OLD):
        return "msp430", 16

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
    Load an ELF file and return architecture info, executable sections,
    data sections, and symbol table.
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

        SHF_ALLOC     = 0x2
        SHF_EXECINSTR = 0x4

        # --- Executable (code) sections ---
        sections: list[ElfSection] = []
        for section in elf.iter_sections():
            if section["sh_flags"] & SHF_EXECINSTR and section["sh_size"] > 0:
                sections.append(ElfSection(
                    name=section.name,
                    vaddr=section["sh_addr"],
                    data=section.data(),
                    size=section["sh_size"],
                ))

        # Fallback: named code sections (stripped binaries)
        if not sections:
            for section in elf.iter_sections():
                if section.name in (".text", "text", ".init", ".fini") and section["sh_size"] > 0:
                    sections.append(ElfSection(
                        name=section.name,
                        vaddr=section["sh_addr"],
                        data=section.data(),
                        size=section["sh_size"],
                    ))

        # Last resort: PT_LOAD executable segments
        if not sections and elf.num_segments() > 0:
            PF_X = 0x1
            for seg in elf.iter_segments():
                if seg.header.p_type == "PT_LOAD" and (seg.header.p_flags & PF_X):
                    sections.append(ElfSection(
                        name=f"seg_{seg.header.p_vaddr:08x}",
                        vaddr=seg.header.p_vaddr,
                        data=seg.data(),
                        size=seg.header.p_filesz,
                    ))

        # --- Data sections (.data, .rodata, .bss, etc.) ---
        code_vaddrs = {(s.vaddr, s.vaddr + s.size) for s in sections}
        data_sections: list[ElfSection] = []
        for section in elf.iter_sections():
            flags = section["sh_flags"]
            sh_size = section["sh_size"]
            if sh_size == 0:
                continue
            # Allocated, non-executable
            if (flags & SHF_ALLOC) and not (flags & SHF_EXECINSTR):
                raw = section.data()  # empty bytes for SHT_NOBITS (.bss)
                data_sections.append(ElfSection(
                    name=section.name,
                    vaddr=section["sh_addr"],
                    data=raw,
                    size=sh_size,
                ))

        # --- Symbol table ---
        symbols: dict[int, str] = {}
        global_syms: set[int] = set()
        for section in elf.iter_sections():
            if isinstance(section, SymbolTableSection):
                for sym in section.iter_symbols():
                    addr = sym["st_value"]
                    name = sym.name
                    if addr == 0 and not name:
                        continue
                    clean_addr = addr & ~1
                    symbols[clean_addr] = name
                    if sym["st_info"]["bind"] in ("STB_GLOBAL", "STB_WEAK"):
                        global_syms.add(clean_addr)

        return ElfInfo(
            arch=arch,
            bits=bits,
            little_endian=little_endian,
            sections=sections,
            data_sections=data_sections,
            symbols=symbols,
            global_syms=global_syms,
        )
