.data
 first: .asciiz "Enter your first number: "
 second: .asciiz "Enter your second number: "
 printRem: .asciiz "Remainder is "
 divi: .asciiz "Div of your numbers is: "
 
.text
main:
   li $v0, 4
   la $a0, first
   syscall
   li $v0, 5
   syscall
   move $t0 $v0   #Reading first number
   
   li $v0, 4
   la $a0, second
   syscall
   li $v0, 5
   syscall
   move $t1 $v0   #Reading second number
   
   div $t0, $t1
   mflo $t2 
   mfhi $t3 
   li $v0, 4
   la $a0, divi 
   syscall 
   li $v0, 1
   move $a0, $t2
   syscall  #Dividing them and printing result
   
   li $v0, 11
   li $a0, 10
   syscall #newline
   
   li $v0, 4
   la $a0, printRem
   syscall 
   li $v0, 1
   move $a0, $t3
   syscall #Printing remainder
   
   
   
   
   
