.data
 enterNum: .asciiz "Enter your number: "
 sumResult: .asciiz "Your result is: "
 
.text
.globl main 
main:
 	li $t0, 0 
 	li $t1, 1
 	
	li $v0, 4
	la $a0, enterNum
	syscall
	
	li $v0, 5
	syscall
	move $t2, $v0
	
loop:
	bgt $t1, $t2 endSum  #If condition is met then iterative $t1 reached number we entered
	add $t0, $t0, $t1 #adding 
	addi $t1, $t1, 1
	j loop
	
endSum:
	li $v0, 4
	la $a0, sumResult
	syscall
	
	li $v0, 1
        move $a0, $t0
        syscall
	
	li $v0, 10
	syscall
	
 