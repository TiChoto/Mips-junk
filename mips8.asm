.data
 enterPrint: .asciiz "Enter number for your sum: "
.text
main:
 li $v0, 4
 la $a0, enterPrint
 syscall
 
 li $v0, 5
 syscall
 move $t2, $v0
 
 li $t0, 0 #iterator
 li $t1, 0 #result of sum
 
  while:
    bgt $t0, $t2, exit
    add $t1, $t1, $t0  #We load sum of previous nubmers + current number into new sum
    addi $t0, $t0, 1 #Iterate by 1
    j while #Repeat
    

exit:
 li $v0, 1
 move $a0, $t1
 syscall #Printing sum
 li $v0, 10
 syscall
    
 