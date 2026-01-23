"""
MSP430 architecture implementation
"""
import angr
import archinfo
import claripy
from angr.simos import SimOS, register_simos
from angr.calling_conventions import SimCC, register_default_cc, SimRegArg, SimStackArg
from .base import ArchitectureConfig


class SimCCMSP430(SimCC):
    """
    MSP430 calling convention (TI GCC/IAR compatible)
    
    Based on MSP430 EABI:
    - Arguments: r12, r13, r14, r15 (first 4), then stack
    - Return value: r12 (16-bit) or r12:r13 (32-bit)
    - Callee-saved: r4-r11
    - Caller-saved: r12-r15
    """
    ARG_REGS = ['r12', 'r13', 'r14', 'r15']
    CALLER_SAVED_REGS = ['r12', 'r13', 'r14', 'r15']
    FP_ARG_REGS = []
    STACKARG_SP_BUFF = 0
    STACKARG_SP_DIFF = 2  # Return address size on stack
    RETURN_ADDR = SimStackArg(0, 2)  # safer
    RETURN_VAL = SimRegArg('r12', 2)
    ARCH = None  # Will work with any MSP430 variant
    
    
    @classmethod
    def _match(cls, arch, args, sp_delta):
        # Match any MSP430 variant (including Sleigh architecture names)
        arch_name = arch.name if hasattr(arch, 'name') else str(arch)
        if 'MSP430' in arch_name or 'TI_MSP430' in arch_name or 'msp430' in arch_name.lower():
            return True
        return False


class SimMSP430(SimOS):
    """MSP430 bare-metal environment"""
    
    def __init__(self, *args, **kwargs):
        super().__init__(*args, name="MSP430", **kwargs)
    
    def configure_project(self):
        self.default_cc = SimCCMSP430(self.arch)
    
    def state_blank(self, **kwargs):
        state = super().state_blank(**kwargs)
        return state


class MSP430Config(ArchitectureConfig):
    """MSP430 architecture configuration"""
    
    @property
    def name(self) -> str:
        return "MSP430"
    
    @property
    def bit_width(self) -> int:
        return 16
    
    def create_calling_convention(self, arch) -> SimCC:
        return SimCCMSP430(arch)
    
    def create_simos(self) -> type:
        return SimMSP430
    
    def get_entry_symbol(self) -> str:
        return "_cstart"
    
    def get_exit_hook_addr(self, proj:angr.Project) -> int:
        exit_addr = 0x002a  #TODO - Hardcoding not ideal but should mostly work
        return exit_addr
    
    def get_input_hook(self) -> angr.SimProcedure:
        """Return SimProcedure for input"""
        return UARTGetCharMSP430()
    
    
    def configure_state_options(self, state: angr.SimState) -> None:
        state.options.add(angr.sim_options.ZERO_FILL_UNCONSTRAINED_MEMORY)
        state.options.add(angr.sim_options.ZERO_FILL_UNCONSTRAINED_REGISTERS)
        state.globals["input_bit_width"] = 16
        state.globals["arch_name"] = "MSP430"
        
        # Initialize stack pointer for MSP430
        # MSP430 stack starts at top of RAM (typically 0x0400 + RAM_SIZE)
        # Using a safe default value
        state.regs.sp = 0x0400  # Adjust based on your device's RAM


# Register with angr - need to register for both simple name and Sleigh names
for arch_name in ['MSP430', 'TI_MSP430', 'TI_MSP430:LE:16:default', 'MSP']:
    try:
        register_default_cc(arch_name, SimCCMSP430)
    except Exception as e:
        pass  # Some might fail, that's ok

register_simos('Standalone App', SimMSP430)
register_simos('UNIX - System V', SimMSP430)
register_simos('none', SimMSP430)

class UARTGetCharMSP430(angr.SimProcedure):
    NO_RET = False
    RETURNS = False

    def run(self):
        idx = self.state.globals.get("uart_idx", 0)
        
        # Create single 32-bit symbolic value
        sym32 = self.state.solver.BVS(f"uart_input_{idx}", 32)
        
        print('\033[91m'+f"Not sure what to expect {sym32}"+'\033[0m' )
        exit
        # Split across two 16-bit registers
        self.state.regs.r12 = sym32[15:0]   # lower half
        self.state.regs.r13 = sym32[31:16]  # upper half
        
        # Track the 32-bit symbolic value
        if "uart_syms" not in self.state.globals:
            self.state.globals["uart_syms"] = []
        self.state.globals["uart_syms"].append(sym32)
        self.state.globals["uart_idx"] = idx + 1
        
        return sym32[15:0]  # or just return None if RETURNS=False