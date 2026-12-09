bubble:	

#### Do not remove this separator. Place all of your code below this line and above the next separator. ####

	# leaf function: only $t regs, so nothing to save on the stack
	# $a0 = pointer to array, $a1 = number of elements
	addi $t0, $a1, -1       # t0 = passes left (n - 1)

bb_outer:
	blez $t0, bb_done       # no passes left -> sorted
	move $t1, $a0           # t1 = pointer to current element
	move $t2, $t0           # t2 = compares this pass

bb_inner:
	lw   $t3, 0($t1)        # t3 = arr[j]
	lw   $t4, 4($t1)        # t4 = arr[j+1]
	ble  $t3, $t4, bb_next  # already in order -> no swap
	sw   $t4, 0($t1)        # swap arr[j] and arr[j+1]
	sw   $t3, 4($t1)

bb_next:
	addi $t1, $t1, 4        # next element (4 bytes)
	addi $t2, $t2, -1
	bgtz $t2, bb_inner

	addi $t0, $t0, -1       # largest value is now at the end
	j    bb_outer

bb_done:
	jr   $ra


#### Do not remove this separator. Place all of your code above this line and below the previous separator. ####
	
main:
	addi $sp, $sp, -4
	sw $ra, 0($sp)

	la $a0, array_string
	jal print_string
	la $a0, arrayA
	li $a1, 4
	jal print_array
	la $a0, sorted_string
	jal print_string
	
	# bubble(arrayA) = 2 3 6 8
	la $a0, arrayA	
	li $a1, 4
	jal bubble
	la $a0, arrayA	
	li $a1, 4
	jal print_array
	
	# return
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

	print_array:
	# save regs to stack
	addi $sp, $sp, -12
	sw $ra, 0($sp)
	sw $s0, 4($sp)
	sw $s1, 8($sp)

	# save base and bound pointers
	move $s0, $a0
	sll $s1, $a1, 2
	add $s1, $s0, $s1

print_array_top:	
	# if at bound, return
	beq $s0, $s1, print_array_return

	# else print entry and space
	lw $a0, 0($s0)
	jal print_int
	jal print_space
 
	# increment pointer and continue
	addi $s0, $s0, 4
	b print_array_top
	
print_array_return:
	# print newline
	jal print_newline

	# restore regs and return
	lw $ra, 0($sp)
	lw $s0, 4($sp)
	lw $s1, 8($sp)
	addi $sp, $sp, 12
	jr $ra

	print_int:
	li $v0, 1 
	syscall
	jr $ra
	
print_newline:
	li $v0, 11
	li $a0, 10
	syscall
	jr $ra

print_space:
	li $v0, 11
	li $a0, 32
	syscall
	jr $ra
	
print_string:
	li $v0, 4
	syscall
	jr $ra


.data
	
arrayA:	.word 3, 6, 2, 8

array_string:	.asciiz "array:"
sorted_string:	.asciiz "sorted:"
