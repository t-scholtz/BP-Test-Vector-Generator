"""
Architecture cores package
"""
from .base import ArchitectureConfig, PathInfo, UARTGetChar, ExitHook
from .msp430 import MSP430Config
from .riscv import RISCVConfig



__all__ = [
    'ArchitectureConfig',
    'PathInfo',
    'UARTGetChar',
    'ExitHook',
    'MSP430Config',
    'RISCVConfig'
]

# Registry for easy architecture lookup
ARCHITECTURES = {
    'msp430': MSP430Config,
    'riscv': RISCVConfig
}

def get_architecture(name: str) -> ArchitectureConfig:
    """Get architecture config by name"""
    name = name.lower()
    if name not in ARCHITECTURES:
        raise ValueError(
            f"Unknown architecture '{name}'. "
            f"Available: {', '.join(ARCHITECTURES.keys())}"
        )
    return ARCHITECTURES[name]()
