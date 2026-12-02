	.text

main:

#### Do not remove this separator. Place all of your code below this line and above the next separator. ####

# int cents = 37;
# int count;
#
# void main() {
#     count = 0;
#
#     while (cents >= 25) {
#         count += 1;
#         cents -= 25;
#     }
#
#     while (cents >= 10) {
#         count += 1;
#         cents -= 10;
#     }
#
#     while (cents >= 5) {
#         count += 1;
#         cents -= 5;
#     }
#
#     count += cents;
# };

	lw $t0, cents	# cents
	li $t1, 0		# count

	while:
    	slti $t2, $t0, 25  # $t2 = (i < n)
    	bne $t2, $zero, end1 # Exit if i >= n

		addi $t1, $t1, 1
		addi $t0, $t0, -25

    	j while            # Repeat
	end1:


	while2:
		slti $t2, $t0, 10 
		bne $t2, $zero, end2

		addi $t1, $t1, 1
		addi ub $t0, $t0, -10

		j while2
	end2:

	while3:
		slti $t2, $t0, 5
		bne $t2, $zero, end3
	
		addi $t1, $t1, 1
		addi $t0, $t0, -5

		j while3

	end3:
	add $t1, $t1, $t0
	sw $t1, count

#### Do not remove this separator. Place all of your code above this line and below the previous separator. ####

	addi $sp, $sp, -4
	sw $ra, 0($sp)
	
	la $a0, cents_string
	jal print_string
	jal print_colon
	lw $a0, cents
	jal print_int
	jal print_newline
	
	la $a0, count_string
	jal print_string
	jal print_colon
	lw $a0, count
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
cents:	.word 37
count:	.word -1

cents_string: .asciiz "cents"
count_string: .asciiz "count"	
