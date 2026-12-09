rfib:	

#### Do not remove this separator. Place all of your code below this line and above the next separator. ####

	# rfib(n) = n if n < 2, else rfib(n-1) + rfib(n-2)
	addi $sp, $sp, -12      # save $ra + the two $s regs we use
	sw   $ra, 0($sp)
	sw   $s0, 4($sp)
	sw   $s1, 8($sp)

	move $v0, $a0           # base case: rfib(0) = 0, rfib(1) = 1
	slti $t0, $a0, 2
	bne  $t0, $zero, rf_done

	move $s0, $a0           # s0 = n (survives the calls)
	addi $a0, $s0, -1
	jal  rfib               # v0 = rfib(n-1)
	move $s1, $v0           # s1 = rfib(n-1)

	addi $a0, $s0, -2
	jal  rfib               # v0 = rfib(n-2)
	add  $v0, $s1, $v0      # v0 = rfib(n-1) + rfib(n-2)

rf_done:
	lw   $ra, 0($sp)
	lw   $s0, 4($sp)
	lw   $s1, 8($sp)
	addi $sp, $sp, 12
	jr   $ra


#### Do not remove this separator. Place all of your code above this line and below the previous separator. ####
main:
	addi $sp, $sp, -4
	sw $ra, 0($sp)

	la $a0, n_string
	jal print_string
	li $a0, 6
	jal print_int
	la $a0, fib_string
	jal print_string

	# rfib(6) = 8
	li $a0, 6
	jal rfib
	move $a0, $v0
	jal print_int

	# return
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

print_string:
	li $v0, 4
	syscall
	jr $ra

print_int:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	li $v0, 1
	syscall
	jal print_newline
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

print_newline:
 	li $v0, 11
 	li $a0, 10
 	syscall
	jr $ra

	.data
n_string:	.asciiz "n:"
fib_string:	.asciiz "fib:"
