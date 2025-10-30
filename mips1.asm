.data
 first: .asciiz "Enter your first number: "
 second: .asciiz "Enter your second number: "
 sum: .asciiz "Sum of your numbers is: "
 printRem: .asciiz "Remainder is "
 subt: .asciiz "Sub of your numbers is: "
 multed: .asciiz "Mult of your numbers is: "
 divi: .asciiz "Div of your numbers is: "
 
.text
main:
   li $v0, 4
   la $a0, first
   syscall
   li $v0, 5
   syscall
   move $t0 $v0  
   
   li $v0, 4
   la $a0, second
   syscall
   li $v0, 5
   syscall
   move $t1 $v0 
     
   
   add $t2, $t0, $t1  
   li $v0, 4
   la $a0, sum  
   syscall
   li $v0, 1
   move $a0, $t2
   syscall 
   
   li $v0, 11
   li $a0, 10
   syscall  #Prints new line
   
   sub $t2, $t0, $t1 
   
   li $v0, 4
   la $a0, subt
   syscall
   li $v0, 1
   move $a0, $t2
   syscall 
   
   li $v0, 11
   la $a0, 10
   syscall #Prints new line
   
   
   
   mul $t2, $t0, $t1 
   li $v0, 4
   la $a0, multed
   syscall 
   li $v0, 1
   move $a0, $t2
   syscall 
   
   li $v0, 11
   li $a0, 10
   syscall #Prints new line
   
   div $t0, $t1
   mflo $t2 #Move quotient from LO to t2
   mfhi $t3 #Remainder, store it from HI reg
   li $v0, 4
   la $a0, divi 
   syscall 
   
   li $v0, 1
   move $a0, $t2
   syscall 
   
   li $v0, 11
   li $a0, 10
   syscall #Prints new line
   
   li $v0, 4
   la $a0, printRem
   syscall 
   li $v0, 1
   move $a0, $t3
   syscall #Prints remainder
   
   
   
   
   
   
