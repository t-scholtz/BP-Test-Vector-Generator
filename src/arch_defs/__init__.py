from .base import ArchBase
from .riscv import RISCVArch
from .msp430 import MSP430Arch

__all__ = ["ArchBase", "RISCVArch","MSP430Arch"]

arch_map = {
            'riscv': RISCVArch,
            'riscvi': RISCVArch,
            'riscvim': RISCVArch,
            'msp430': MSP430Arch
        }