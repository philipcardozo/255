	.text

main:

#### Do not remove this separator. Place all of your code below this line and above the next separator. ####

# int n = 5;
# int fib;
#
# void main() {
#     int x = 0;
#     int y = 1;
#     int z = 0;
#
#     for (int i = 0; i < n; i++) {
#         z = x + y;
#         x = y;
#         y = z;
#     }
#
#     fib = x;
# }

	lw $t5, n
	# No need lw $t1, fib

	addi $t0, $zero, 0 # x = 0
	addi $t1, $zero, 1	# y = 1
	addi $t2, $zero, 0	# z = 0

	li $t3, 0 # i

	beq $t4, $zero, endloop

	loop:
		slt $t4, $t3, $t5 		# returs 1 for i (t4) < n (t5)
		beq $t4, $t5, endloop # if t4 is 0 i ≥ n -> endloop
		add $t2, $t0, $t1
		move $t0, $t1
		move $t1, $t2
		addi $t3, $t3, 1  # i++ = 1
		b loop

	endloop:		

	sw $t0, fib 	# fib = x



#### Do not remove this separator. Place all of your code above this line and below the previous separator. ####

	addi $sp, $sp, -4
	sw $ra, 0($sp)

	la $a0, n_string
	jal print_string
	jal print_colon
	lw $a0, n
	jal print_int
	jal print_newline

	la $a0, fib_string
	jal print_string
	jal print_colon
	lw $a0, fib
	jal print_int
	jal print_newline

	lw $ra, 0($sp)
	addi $sp, $sp, 4

	jr $ra

	
print_int:
	li $v0, 1
	syscall
	jr $ra
	
print_string:
	li $v0, 4
	syscall
	jr $ra
	
print_newline:
 	li $v0, 11
 	li $a0, 10
 	syscall
	jr $ra

print_colon:
	li $v0, 11
	li $a0, 58
	syscall
	jr $ra


	.data
n:	.word 8
fib:	.word -1

n_string: .asciiz "n"
fib_string: .asciiz "fib"
