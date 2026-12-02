	.text

main:

#### Do not remove this separator. Place all of your code below this line and above the next separator. ####
# int n = 5;
# int steps;
#
# int main() {
#     steps = 1;
#     while (n > 1) {
#         if (n % 2 == 0) {
#             n = n / 2;
#         } else {
#             n = 3*n + 1;
#         }
#         steps++;
#     }
# }


	lw $t0, n		# n = number
	li $t1, 1 		# steps = 1

	while:
		slti $t2, $t0, 2 	# exit when n <= 1
		bne $t2, $zero, end
		
		rem $t3, $t0, 2		# remainder
		# add $t3, $zero, ($t0 % 2)
		bne $t3, $zero, else

		halt:
			div $t0, $t0, 2
			addi $t1, $t1, 1 # steps
			j while	

		else:
			mul $t0, $t0, 3
			addi $t0, $t0, 1

			addi $t1, $t1, 1 # steps
			j while

			
	

	end:	
	sw $t0, n
	sw $t1, steps
	

#### Do not remove this separator. Place all of your code above this line and below the previous separator. ####

	addi $sp, $sp, -4
	sw $ra, 0($sp)

	la $a0, n_string
	jal print_string
	jal print_colon
	lw $a0, n
	jal print_int
	jal print_newline

	la $a0, steps_string
	jal print_string
	jal print_colon
	lw $a0, steps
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

n:	.word 10
steps:	.word -1

n_string:	.asciiz "n"
steps_string:	.asciiz "steps"
