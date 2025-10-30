.data
 enterPrint: .asciiz "Enter your number: "
 oddPrint: .asciiz "Number is odd"
 evenPrint: .asciiz "Number is even"
 
.text
main:
 li $v0, 4
 la $a0, enterPrint
 syscall
 
 li $v0, 5
 syscall
 move $t0, $v0
 
 li $t1, 2
 div $t0, $t1
 mfhi $t0 #We store remainder of t0 / 2 from HI
 
 beq $t0, 0, even   #Check if number is even and label into even
 beq $t0, 1, odd   #Check if number is odd and label into odd
 
even:
 li $v0, 4
 la $a0, evenPrint
 syscall
 
 li $v0, 10
 la $a0, 11
 syscall #had to end program manually to avoid printing two messages
 
odd:
 li $v0, 4
 la $a0, oddPrint
 syscall

 
