.text

square:
    # Argument is in $a0
    mul $t0, $a0, $a0
    move $v0, $t0
    jr $ra

main:
    # Allocate space on stack
    addi $sp, $sp, -4

    # Store return address
    sw $ra, 0($sp)

    # First function call: 2 squared
    li $a0, 2
    jal square

    move $s0, $v0

    # Second function call: 4 squared
    li $a0, 4
    jal square

    # Add both results
    add $t0, $s0, $v0

    # Print result
    move $a0, $t0
    li $v0, 1
    syscall

    # Restore return address
    lw $ra, 0($sp)

    # Deallocate stack space
    addi $sp, $sp, 4

    # Exit program
    li $v0, 10
    syscall