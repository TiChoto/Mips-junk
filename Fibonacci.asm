.data
  fibo: .asciiz "Enter your Fibo term: "
  result: .asciiz "On this index of Fibo there is: "

.text
.globl main
main:
	li $v0, 4
	la $a0, fibo
	syscall 
	
	li $v0, 5
	syscall
	move $t0, $v0
	
	li $t1, 0 
	li $t2, 1 
	li $t3, 0 

loop:
	bge $t3, $t0, print
	add $t4, $t1, $t2
	move $t1, $t2
	move $t2, $t4
	addi $t3, $t3 ,1
	j loop

print:
        li $v0, 4
	la $a0, result
	syscall
	
	li $v0, 1
	move $a0, $t1
	syscall
	
	li $v0, 10
	syscall
	
	