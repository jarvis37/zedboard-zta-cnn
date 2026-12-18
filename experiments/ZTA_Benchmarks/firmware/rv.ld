ENTRY(_start)
SECTIONS { . = 0x10000; .text : { KEEP(*(.entry)) *(.text*) } .rodata : { *(.rodata*) *(.srodata*) } }
