.section .text
.global _start

_start:
    # Initialize registers
    li x1, 0
    li x2, 0

loop:
    # Increment x1
    addi x1, x1, 1
    
    # Check if x1 > 10
    li x2, 10
    bge x1, x2, sleep

    # Jump back to loop
    j loop

sleep:
    # Wait for interrupt (enters sleep mode)
    wfi
    # Jump back to loop if woken up
    j loop
