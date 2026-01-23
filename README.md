# BSG_Project


Todo - MSP Add trampoline code stuff to it - Make docker images that can be used to run this stuff - Prob need to set up compilers for docker downloading



## Angr Setup

In order to get Angr(Version: 9.2.193) to work with MSP430 its nessary to implement a calling convetion for it, as the default one causes problem.

I used this as the callening convetion in angr/calling_convetions.py

```
class SimCCMSP430(SimCC):
    # Argument registers (in order)
    ARG_REGS = ["r12", "r13", "r14", "r15"]
    # Caller-saved registers (can be clobbered by function calls)
    CALLER_SAVED_REGS = ["r12", "r13", "r14", "r15"]
    # Callee-saved registers (must be preserved)
    # Note: r4-r11 in MSP430
    # No floating point registers on MSP430
    FP_ARG_REGS = []
    # Stack buffer (for alignment)
    STACKARG_SP_BUFF = 0
    # Return address location (on stack)
    RETURN_ADDR = SimStackArg(0, 2)  # safer
    # Return value location (r12 for 16-bit, r12:r13 for 32-bit)
    RETURN_VAL = SimRegArg("r12", 2)
    
    ARCH = None
```

And registered it here:
```
CC: dict[str, dict[str, list[type[SimCC]]]] = {
    "AMD64": {
        "default": [SimCCSystemVAMD64],
        "Linux": [SimCCSystemVAMD64],
        "Win32": [SimCCMicrosoftAMD64],
    }, ....
    "MSP430": {
        "default": [SimCCMSP430]
    },
```

You may also need to add analysis to get it to recognise your input file:
```
ARCH_NAME_ALIASES = {
    "X86": ["x8632"],
    "AMD64": ["x86-64", "x86_64", "x8664"],
    "ARMEL": [],
    "ARMHF": [],
    "ARMCortexM": [],
    "AARCH64": ["arm64", "aarch64"],
    "MIPS32": [],
    "MIPS64": [],
    "PPC32": ["powerpc32"],
    "PPC64": ["powerpc64"],
    "Soot": [],
    "AVR8": ["avr8"],
    "MSP": [],
    "S390X": [],
    "MSP430": ["TI_MSP430","MSP430","msp430","TI_MSP430:LE:16:default"],
}
```

Also you may need to downgrade your pycparser to V2.21