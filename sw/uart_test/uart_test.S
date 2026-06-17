.section .text
.globl _start
_start:
    # UART TX register address (matches your wrapper's UART base)
    li a0, 0x80001000
    li a1, 0x41          # character 'A'
    sw a1, 0(a0)         # write to TX register (no status check)
loop:
    j loop               # infinite loop
