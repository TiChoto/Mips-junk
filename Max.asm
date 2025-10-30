.data
  first: .asciiz "Enter your first number: "
  second: .asciiz "Enter your second number: "
.text
.globl main
main:
	li $v0, 4
	la $a0, first
	syscall
	
	li $v0, 5
	syscall
	move $t0, $v0
	
	li $v0, 4
	la $a0, second
	syscall
	
	li $v0, 5
	syscall
	move $t1, $v0
	
max:
	bge $t0, $t1 maxFirst
	j maxSecond

maxFirst:
	li $v0, 1
	move $a0, $t0
	syscall
	
	li $v0, 10
	syscall
	
maxSecond: 
	li $v0, 1
	move $a0, $t1
	syscall


	
	
  