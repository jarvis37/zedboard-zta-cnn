ENTRY(_start)
SECTIONS {
 . = 0x02000000;
 .text : { KEEP(*(.start)) *(.text*) }
 .rodata : { *(.rodata*) }
 .data : { *(.data*) }
 .bss : { *(.bss*) *(COMMON) }
}
