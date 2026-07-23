OUTPUT_ARCH( "riscv" )
ENTRY( _start )

MEMORY
{
  /* Instruction Memory: Starts at 0x0, Length 8KB */
  ROM (rx)  : ORIGIN = 0x00000000, LENGTH = 0x2000
  
  /* Data Memory: Starts at 0x2000, Length 8KB */
  RAM (rwx) : ORIGIN = 0x00002000, LENGTH = 0x2000
}

SECTIONS
{
  .text : {
    *(.init)    /* Bootloader goes first at 0x0 */
    *(.text*)   /* C code follows */
  } >ROM

  .data : {
    *(.data*)   /* Initialized variables */
    *(.sdata*)
  } >RAM

  .bss : {
    *(.bss*)    /* Uninitialized variables */
    *(.sbss*)
  } >RAM
}