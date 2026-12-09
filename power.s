power:

#### Do not remove this separator. Place all of your code below this line and above the next separator. ####
	# power(a, n) = a^n for a non-negative exponent n
	# $a0 = base (a)
	# $a1 = exponent (n)
	# $t1 = preserved original base
	# $v0 = return value

	move $t1, $a0
	li   $a0, 1             # result starts at 1 (a^0)

ifzero:
	bne  $a1, $zero, ifnotzero   # n > 0 -> multiply
	j    endloop                 # n == 0 -> result is 1

ifnotzero:
	mul  $a0, $a0, $t1      # result *= base
	addi $a1, $a1, -1       # n--

	beq  $a1, $zero, endloop
	j    ifnotzero

endloop:
	move $v0, $a0
	jr   $ra

#### Do not remove this separator. Place all of your code above this line and below the previous separator. ####

main:
	addi $sp, $sp, -4
	sw   $ra, 0($sp)

	la $a0, a_string
	jal print_string
	li $a0, 2
	jal print_int
	la $a0, n_string
	jal print_string
	li $a0, 5
	jal print_int
	la $a0, pow_string
	jal print_string
	
	# power(2, 5) = 32
	li  $a0, 2
	li  $a1, 5
	jal power
	move $a0, $v0
	jal print_int

	# return
	lw   $ra, 0($sp)
	addi $sp, $sp, 4
	jr   $ra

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
a_string:	.asciiz "a:"
pow_string:	.asciiz "pow:"
