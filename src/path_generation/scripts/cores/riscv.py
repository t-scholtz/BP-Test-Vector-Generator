"""
RISC-V architecture implementation
"""
import angr
from angr.simos import SimOS, register_simos
from angr.calling_conventions import SimCC, register_default_cc, SimRegArg
from .base import ArchitectureConfig


class SimCCRISCV(SimCC):
    """RISC-V calling convention"""
    ARG_REGS = ['a0', 'a1', 'a2', 'a3', 'a4', 'a5', 'a6', 'a7']
    RETURN_ADDR = SimRegArg('ra', 4)
    
    def __init__(self, arch):
        super().__init__(arch)
        self.RETURN_VAL = SimRegArg('a0', 4)
    
    @property
    def return_val(self):
        return SimRegArg('a0', 4)


class SimRISCV(SimOS):
    """RISC-V bare-metal environment"""
    
    def __init__(self, *args, **kwargs):
        super().__init__(*args, name="RISCV", **kwargs)
    
    def configure_project(self):
        self.default_cc = SimCCRISCV(self.arch)
    
    def state_blank(self, **kwargs):
        state = super().state_blank(**kwargs)
        return state


class RISCVConfig(ArchitectureConfig):
    """RISC-V architecture configuration"""
    
    @property
    def name(self) -> str:
        return "RISCV"
    
    @property
    def bit_width(self) -> int:
        return 32
    
    def create_calling_convention(self, arch) -> SimCC:
        return SimCCRISCV(arch)
    
    def create_simos(self) -> type:
        return SimRISCV
    
    def get_entry_symbol(self) -> str:
        return "_start"
    
    def configure_state_options(self, state: angr.SimState) -> None:
        state.options.add(angr.sim_options.ZERO_FILL_UNCONSTRAINED_MEMORY)
        state.options.add(angr.sim_options.ZERO_FILL_UNCONSTRAINED_REGISTERS)
        state.globals["input_bit_width"] = 32


# Register with angr
register_default_cc('RISCV', SimCCRISCV)
register_simos('Standalone App', SimRISCV)
register_simos('UNIX - System V', SimRISCV)
register_simos('none', SimRISCV)