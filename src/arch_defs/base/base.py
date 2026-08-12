"""
base.py - Abtract parser class
"""

from __future__ import annotations

import os
from abc import ABC, abstractmethod
from dataclasses import dataclass, field
from typing import Dict, List, Optional, Pattern, Set
from data_classes.instruction import Instruction


# ---------------------------------------------------------------------------
# Syntax / mutant generation base class
# ---------------------------------------------------------------------------

class SyntaxArch:
    """
    Base class for architecture-specific mutant test-vector generation.

    The Analyzer in syntax_gen instantiates the correct subclass via
    get_syntax_arch(arch_string) and calls the out_* methods to produce
    one .s file per mutant.

    Override the properties and out_* methods in each arch subclass.
    """

    @property
    def word_size(self) -> int:
        return 4

    @property
    def setup_start_len(self) -> int:
        return 0

    @property
    def jmp(self) -> str:
        return ""

    @property
    def setup_start(self) -> str:
        return ""

    @property
    def setup_end(self) -> str:
        return ""

    @property
    def io_test(self) -> str:
        return ""

    @property
    def lwsw_test(self) -> str:
        return ""

    @property
    def start_test(self) -> str:
        """
        Minimal boot-only vector: reset boilerplate (stack/watchdog init)
        followed immediately by the halt trap. Guarantees every arch always
        emits at least one working start.hex, independent of whatever the
        rest of a given generation run does or doesn't produce.
        """
        return ""

    def out_start(self, out_dir: str) -> None:
        with open(os.path.join(out_dir, "start.s"), "w") as f:
            f.write(self.start_test)

    def compress_cmp(self, cmps: List[int], branches: List[int], lookup: Dict[int, Instruction]) -> List[int]:
        return cmps

    def out_jump(self, addr: int, lookup: dict, file: str):
        pass

    def out_branch(self, addr: int, lookup: Dict[int, Instruction], file:str) -> None:
        pass

    def out_cmp(self, addr: int, lookup: Dict[int, Instruction], file:str) -> None:
        pass

    def out_code_block(self, block: List[int], lookup: Dict[int, Instruction], file:str) -> None:
        pass

    def out_coverage(out_dir: str):
        pass

    def set_reg_to_input(self, reg: str) -> str:
        return ""

    def compress_trampoline(self, trampoline_list: List[int]) -> List[int]:
        """
        Optionally compress the ordered list of trampoline-dispatch target
        addresses before it's written out as the jump_table. Default is a
        no-op (returns the list unchanged); archs that support a compressed
        table encoding (and decode it in setup_tramp's dispatcher) override
        this.
        """
        return trampoline_list

    def tramp_init_call(self) -> Optional[str]:
        """
        Instruction text that calls the one-time trampoline-register init
        routine. Returning None/"" disables the call-to-main patch in the
        analyzer (the default — only archs that need it override this).
        """
        return None

    @property
    def tramp_init_pad_instrs(self) -> int:
        """
        Number of instructions immediately after the call-to-main site that
        get dropped to make room for tramp_init_call. Their combined byte
        size must equal tramp_init_call's encoded size, or addresses after
        this point would shift.
        """
        return 0


# ---------------------------------------------------------------------------
# Factory
# ---------------------------------------------------------------------------

def get_syntax_arch(arch: str) -> "SyntaxArch":
    from arch_defs.riscv.riscv import RISCVSyntaxGen
    from arch_defs.msp430.msp430 import MSP430SyntaxGen

    _map = {
        "riscvi":  RISCVSyntaxGen,
        "riscvim": RISCVSyntaxGen,
        "msp430":  MSP430SyntaxGen,
    }
    cls = _map.get(arch.lower())
    if cls is None:
        raise ValueError(f"No SyntaxArch for arch {arch!r}. Supported: {list(_map)}")
    return cls()