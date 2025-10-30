.data
  whyIsEightSoEasy: .asciiz "Hello, MIPS Assembly!"
  whySoHard: .asciiz "Why are you so difficult?"
  
.text
 li $v0, 4
 la $a0, whyIsEightSoEasy
 syscall
 
 li $v0, 11
 la $a0, 10
 syscall
 
 li $v0, 4
 la $a0, whySoHard
 syscall
 
 li $v0, 10
 syscall