/*
 * Initial x86_64 kernel linker script.
 * This layout is a development placeholder; it will be aligned with the
 * selected Limine memory layout when boot protocol integration is added.
 */

ENTRY(kmain)

SECTIONS
{
    . = 0x100000;

    .text ALIGN(4K) :
    {
        *(.text .text.*)
    }

    .rodata ALIGN(4K) :
    {
        *(.rodata .rodata.*)
    }

    .data ALIGN(4K) :
    {
        *(.data .data.*)
    }

    .bss ALIGN(4K) :
    {
        *(COMMON)
        *(.bss .bss.*)
    }
}
