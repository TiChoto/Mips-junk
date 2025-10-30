.data
 numberPrint: .asciiz "Enter your number: "
 resultPrint: .asciiz "Result is: "

.text
.globl main
main:
 li $v0, 4
 la $a0, numberPrint
 syscall

 li $v0, 5
 syscall
 move $a0, $v0
 
 jal fact #Jumps at fact adress
 move $t0, $v0 #Result to t0
 
 li $v0, 4
 la $a0, resultPrint
 syscall
 
 li $v0, 1
 move $a0, $t0
 syscall
 
 li $v0, 10           
 syscall #Exit program     
 
fact:
 beq $a0, $zero, basec  #This is base case, if number equals 0 then it returns 1, since 0! = 1
 addi $sp, $sp, -8
 sw $a0, 4($sp) #saves a0
 sw $ra, 0($sp) #saves ra
 
 addi $a0, $a0, -1
 jal fact
 
 lw $a0, 4($sp) #restores a0
 lw $ra, 0($sp) #restores ra
 addi $sp, $sp, 8 
 
 mul $v0, $v0, $a0 #multiply by entered number
 jr $ra

basec:
 li $v0, 1
 jr $ra
 
 
 
 
 
