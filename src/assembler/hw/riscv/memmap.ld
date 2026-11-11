/* memmap */
OUTPUT_ARCH("riscv")
__bram_size = 0x60000;
__rom_size = 0x40000;
MEMORY
{
    ROM  : ORIGIN = 0x00000000,                 LENGTH = __rom_size
    RAM  : ORIGIN = (ORIGIN(ROM) + __rom_size), LENGTH = (__bram_size - __rom_size)
    HEAP : ORIGIN = (ORIGIN(ROM) + __rom_size), LENGTH = (__bram_size - __rom_size)
}
IO_BASE = 0x40000000;
SECTIONS
{
    .text : ALIGN(4)
    {
        *(.text.boot)
        *(.text)
    } > ROM
    
    .rodata : ALIGN(4)
    {
        __rodata_start = .;
        *(.rodata)
        *(.rodata.*)
        __rodata_end = .;
    } > ROM
    
    /* Fixed address: boot.s loads it into tp (lui tp, 0x30). */
    .inj 0x30000 :
    {
        *(.inj)
    } > ROM
    
    .bss  : ALIGN(4)
    {
        *(.bss*)
    } > RAM
    
    .heap : ALIGN(4)
    {
        *(.heap*)
    } > HEAP
}
ENTRY(_start)
_stacktop = ORIGIN(RAM) + LENGTH(RAM);
__heap_start = ORIGIN(HEAP);
__heap_end = ORIGIN(HEAP) + LENGTH(HEAP);