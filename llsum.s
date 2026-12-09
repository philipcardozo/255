llsum:

#### Do not remove this separator. Place all of your code below this line and above the next separator. ####

	# llsum(cell) = 0 if cell is null, else cell.value + llsum(cell.next)
	addi $sp, $sp, -8       # save $ra + the $s reg we use
	sw   $ra, 0($sp)
	sw   $s0, 4($sp)

	li   $v0, 0             # base case: empty list sums to 0
	beq  $a0, $zero, ll_done

	lw   $s0, 0($a0)        # s0 = value (first 4 bytes)
	lw   $a0, 4($a0)        # a0 = next pointer (next 4 bytes)
	jal  llsum              # v0 = sum of the rest
	add  $v0, $s0, $v0      # v0 = value + sum of the rest

ll_done:
	lw   $ra, 0($sp)
	lw   $s0, 4($sp)
	addi $sp, $sp, 8
	jr   $ra

#### Do not remove this separator. Place all of your code above this line and below the previous separator. ####

main:
	addi $sp, $sp, -4
	sw $ra, 0($sp)

	la $a0, list_string
	jal print_string
	la $a0, listA0
	jal print_list
	la $a0, sum_string
	jal print_string
	
	# llsum(listA) = -680
	la $a0, listA0
	jal llsum
	move $a0, $v0
	jal print_int
	jal print_newline
	
	# return
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

print_list:
        addi  $sp, $sp, -8
        sw    $ra, 4($sp)
        sw    $s0, 0($sp)
        move  $s0, $a0  
        beq   $s0, $zero, pl_done
pl_loop:
	lw $a0, 0($s0)
	jal print_int
        lw    $t1, 4($s0)  
        beq   $t1, $zero, pl_done 
        jal   print_arrow
        move  $s0, $t1
        j     pl_loop
pl_done:
	jal print_newline
        lw    $s0, 0($sp)
        lw    $ra, 4($sp)
        addi  $sp, $sp, 8
        jr    $ra
	
print_int:
	li $v0, 1 
	syscall
	jr $ra

print_newline:
 	li $v0, 11
 	li $a0, 10
 	syscall
	jr $ra

print_string:
	li $v0, 4
	syscall
	jr $ra

print_arrow:
	li $v0, 11
	li $a0, 45
	syscall
	li $a0, 62
	syscall
	jr $ra
	
.data

list_string:	.asciiz "list:"
sum_string:	.asciiz "sum:"
	
listA2: .word -927, 0
listA1: .word 514, listA2
listA0: .word -267, listA1
