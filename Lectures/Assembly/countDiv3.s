	.text

	###########################################################################################
	# TODO: Write a function countDiv3 that returns the number of integers from 1 to n that   #
	#       are divisible by 3.								  #
	#											  #
	#       The input argument n provided in $a0, and the result should be returned in $v0.   #
	#										          #
	#       You must use the provided function 'div3' to test if a number is divisible by 3.  #
	#       Note that the provided code is written to test MIPS calling conventions.          #
	#                    								          #
	###########################################################################################

countDiv3:
	# TODO: save $ra and any callee-saved registers that will be overwritten
	
	# TODO: setup loop
	
	# TODO: loop from 1 to input arg
	
	# TODO: (inside loop) call div3 to check if i is divisible by 3
	
	# TODO: (inside loop) if divisible, add to count

	# TODO: (inside loop) repeat loop
	
	# TODO: restore $ra and callee-saved registers and return count	

	######################################
	# Do not alter code below this block #
	######################################

	#############################################
	# div3(a)				    #
	#   returns 1 if x % 3 == 0, else returns 0 #
	#   input in $a0			    #
	#   return result in $v0		    #
	############################################# 
div3:
	rem $t0, $a0, 3
	beq $t0, $0, true
	li $v0, 0
	b div3_endif

true:
	li $v0, 1

div3_endif:
	# clobber all non-preserved registers (except $v0)
	li $a0, 0x56ef789a
	li $a1, 0x56ef789a
	li $a2, 0x56ef789a
	li $a3, 0x56ef789a
	li $v1, 0x56ef789a
	li $t0, 0x56ef789a
	li $t1, 0x56ef789a
	li $t2, 0x56ef789a
	li $t3, 0x56ef789a
	li $t4, 0x56ef789a
	li $t5, 0x56ef789a
	li $t6, 0x56ef789a
	li $t7, 0x56ef789a
	li $t8, 0x56ef789a
	li $t9, 0x56ef789a

	jr $ra
	
	######################################
	# print_int(a)                       #
	#   prints int a followed by a space #
	#   input in $a0                     #
	######################################
print_int:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	li $v0, 1
	syscall
	jal print_space
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

	#################
	# print_space() #
	#    prints ' ' #
	#################
print_space:
	li $a0, 32
	li $v0, 11
	syscall
	jr $ra

	###################
	# print_newline() #
	#   prints '\n'   #
	###################
print_newline:
	li $a0, 10
	li $v0, 11
	syscall
	jr $ra
	
	##########
	# main() #
	##########
main:
	# save $ra and all preserved registers
	addi $sp, $sp, -36
	sw $ra, 0($sp)
	sw $s0, 4($sp)
	sw $s1, 8($sp)
	sw $s2, 12($sp)
	sw $s3, 16($sp)
	sw $s4, 20($sp)
	sw $s5, 24($sp)
	sw $s6, 28($sp)
	sw $s7, 32($sp)

	# clobber all preserved registers
	li $s0, 0xab12cd34
	li $s1, 0xab12cd34
	li $s2, 0xab12cd34
	li $s3, 0xab12cd34
	li $s4, 0xab12cd34
	li $s5, 0xab12cd34
	li $s6, 0xab12cd34
	li $s7, 0xab12cd34

	# countDiv3(10)
	li $a0, 10
	jal countDiv3

	# print result
	move $a0, $v0
	jal print_int

	# check preserved registers
	jal print_newline
	la $a0, preserved_string
	li $v0, 4
	syscall
	
	li $t0, 0xab12cd34
	bne $s0, $t0, preserved_fail
	bne $s1, $t0, preserved_fail
	bne $s2, $t0, preserved_fail
	bne $s3, $t0, preserved_fail
	bne $s4, $t0, preserved_fail
	bne $s5, $t0, preserved_fail
	bne $s6, $t0, preserved_fail
	bne $s7, $t0, preserved_fail

	# if here: all callee-saved registers preserved
	la $a0, pass_string
	li $v0, 4
	syscall
	b preserved_endif

preserved_fail:
	la $a0, fail_string
	li $v0, 4
	syscall

preserved_endif:	
	
	# restore $ra and preserved registers and return
	lw $ra, 0($sp)
	sw $s0, 4($sp)
	sw $s1, 8($sp)
	sw $s2, 12($sp)
	sw $s3, 16($sp)
	sw $s4, 20($sp)
	sw $s5, 24($sp)
	sw $s6, 28($sp)
	sw $s7, 32($sp)
	addi $sp, $sp, 36
	jr $ra
	    
	.data
preserved_string:	.asciiz "preserved register convention check: "
pass_string:		.asciiz "PASS"
fail_string:		.asciiz "FAIL"
