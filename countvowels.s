countvowels:
	
#### Do not remove this separator. Place all of your code below this line and above the next separator. ####

	addi $sp, $sp, -12      # save $ra + the two $s regs we use
	sw   $ra, 0($sp)
	sw   $s0, 4($sp)
	sw   $s1, 8($sp)

	move $s0, $a0           # s0 = pointer to current char
	li   $s1, 0             # s1 = count

cv_loop:
	lb   $a0, 0($s0)        # load one byte (char)
	beq  $a0, $zero, cv_done   # null terminator -> stop
	jal  isvowel            # v0 = 1 if vowel, else 0
	add  $s1, $s1, $v0
	addi $s0, $s0, 1        # next char (1 byte)
	j    cv_loop

cv_done:
	move $v0, $s1
	lw   $ra, 0($sp)
	lw   $s0, 4($sp)
	lw   $s1, 8($sp)
	addi $sp, $sp, 12
	jr   $ra

#### Do not remove this separator. Place all of your code above this line and below the previous separator. ####
	
	##########################################################
	# isvowel helper function                                #
	# input:  $a0 = character                                #
	# return: $v0 = 1 if vowel (A E I O U a e i o u), else 0 #
	##########################################################
isvowel:
	# compare against lowercase vowels
	li $t0, 'a'
	beq $a0, $t0, isvowel_yes
	li $t0, 'e'
	beq $a0, $t0, isvowel_yes
	li $t0, 'i'
	beq $a0, $t0, isvowel_yes
	li $t0, 'o'
	beq $a0, $t0, isvowel_yes
	li $t0, 'u'
	beq $a0, $t0, isvowel_yes

	# compare against uppercase vowels
	li $t0, 'A'
	beq $a0, $t0, isvowel_yes
	li $t0, 'E'
	beq $a0, $t0, isvowel_yes
	li $t0, 'I'
	beq $a0, $t0, isvowel_yes
	li $t0, 'O'
	beq $a0, $t0, isvowel_yes
	li $t0, 'U'
	beq $a0, $t0, isvowel_yes

	# not a vowel
	li $v0, 0
	b isvowel_exit

isvowel_yes:
	li $v0, 1

isvowel_exit:	
	jr $ra

	##########################################################
	# end isvowel helper function                            #
	##########################################################

main:
	addi $sp, $sp, -4
	sw   $ra, 0($sp)

	la  $a0, input_string
	jal print_string
	jal print_newline
	la $a0, vowels_string
	jal print_string

	# countvowels("Hello CS255") = 2
	la  $a0, input_string
	jal countvowels

	move $a0, $v0
	jal print_int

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
input_string:  .asciiz "Hello CS255"
vowels_string:  .asciiz "vowels:"
