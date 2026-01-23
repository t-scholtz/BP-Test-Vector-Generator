"""
Abstract base classes for architecture support
"""
import angr
import claripy
from abc import ABC, abstractmethod
from angr.simos import SimOS
from angr.calling_conventions import SimCC
from dataclasses import dataclass
from typing import List, Any


@dataclass
class PathInfo:
    """Information about a discovered execution path"""
    path_id: int
    depth: int
    input_bytes: List[int]
    addresses: List[int]
    constraints: Any = None
    state: Any = None  # Store state for constraint replay


class ArchitectureConfig(ABC):
    """Abstract base class for architecture-specific configurations"""
    
    @property
    @abstractmethod
    def name(self) -> str:
        """Architecture name"""
        pass
    
    @abstractmethod
    def create_calling_convention(self, arch) -> SimCC:
        """Create architecture-specific calling convention"""
        pass
    
    @abstractmethod
    def create_simos(self) -> type:
        """Create architecture-specific SimOS class"""
        pass
    
    @abstractmethod
    def get_entry_symbol(self) -> str:
        """Get the entry point symbol name"""
        pass
    
    def get_input_hook_addr(self, proj:angr.Project) -> int:
        input_symbol = "getchar_uart"
        input_addr = proj.loader.find_symbol(input_symbol).rebased_addr
        return input_addr
    
    def get_exit_hook_addr(self, proj:angr.Project) -> int:
        exit_symbol = "_exit"
        exit_addr = proj.loader.find_symbol(exit_symbol).rebased_addr
        return exit_addr
    
    @abstractmethod
    def configure_state_options(self, state: angr.SimState) -> None:
        """Configure architecture-specific state options"""
        pass

    def get_input_hook(self) -> angr.SimProcedure:
        """Return SimProcedure for input"""
        return UARTGetChar()

    def get_exit_hook(self) -> angr.SimProcedure:
        """Return SimProcedure for exit"""
        return ExitHook()


# Generic hooks
class UARTGetChar(angr.SimProcedure):
    """Generic UART input hook"""
    
    def run(self):
        idx = self.state.globals["uart_idx"]
        bit_width = self.state.globals.get("input_bit_width", 16)
        
        # Create symbolic input
        sym = claripy.BVS(f"uart_input_{idx}", bit_width)
        
        # Track symbolic inputs
        self.state.globals["uart_syms"].append(sym)
        self.state.globals["uart_idx"] += 1
        
        # Return the symbolic value
        # With proper calling convention, angr will handle placing it correctly
        return sym


class ExitHook(angr.SimProcedure):
    """Hook to cleanly terminate paths"""
    NO_RET = True
    def run(self):
        self.exit(0)