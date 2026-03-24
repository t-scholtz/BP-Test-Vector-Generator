from .base import ArchBase, Line
from .riscv import RISCVArch
from .msp430 import MSP430Arch

__all__ = ["ArchBase", "Line", "RISCVArch","MSP430Arch"]

arch_map = {
            'riscv': RISCVArch,
            'riscvi': RISCVArch,
            'riscvim': RISCVArch,
            'msp430': MSP430Arch
        }