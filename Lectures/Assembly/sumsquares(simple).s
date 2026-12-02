.text

square:
    # arg is in $a0
    mul $t0, $a0, $a0
    move $v0, $t0
    jr $ra

main:
    li $a0, 2
    jal square

    # Print result
    move $a0, $v0
    li $v0, 1
    syscall

    # Exit program
    li $v0, 10
    syscall