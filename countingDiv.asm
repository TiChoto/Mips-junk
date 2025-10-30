.data
  divider: .asciiz "Enter your divider: "
  result: .asciiz "Your number has this much divisors: "
.text
.globl main
main:
	li $v0, 4
	la $a0, divider
	syscall
	
        li $v0, 5
        syscall
        move $t0, $v0
        
        li $t1, 1
        li $t2, 0
        div $t3, $t0, 2
        
        
count:
	 bgt $t1, $t0 print
	 div $t0, $t1
	 mfhi $t4
	 beq $t4, $zero, isDivisor
	 j nextDiv
	 
isDivisor:
	addi $t2, $t2, 1

nextDiv:
       addi $t1, $t1, 1
       j count

print:
        li $v0, 4
        la $a0, result
        syscall
        
        li $v0, 1
        move $a0, $t2
        syscall
        
        li $v0, 10
        syscall
        
	
        
        