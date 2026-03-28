"""
Symbolic execution analysis scripts
"""
from .manager import setup
from .cores import get_architecture, ARCHITECTURES

__all__ = [
    'manager',
    'setup',
    'get_architecture',
    'ARCHITECTURES'
]