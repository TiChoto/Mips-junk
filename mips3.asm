.data
 enterPrint: .asciiz "Enter a number: "
 numberPrint: .asciiz "You entered: "
 
.text
 main:
 
  li $v0, 4
  la $a0, enterPrint 
  syscall #Prints enterPrint
 
  li $v0, 5
  syscall
  move $t0, $v0
  
  li $v0, 4
  la $a0, numberPrint
  syscall #Prints numberPrint
  
  li $v0, 1
  move $a0, $t0
  syscall
   