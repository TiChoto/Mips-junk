.data 
.text
 li $t1, 5
 li $t2, 10
 
 xor $t1, $t1, $t2
 xor $t2, $t1, $t2
 xor $t1, $t1, $t2 #Swappings without third one
 
 li $v0, 1
 move $a0, $t1
 syscall #Print first one
 
 li $v0, 11
 la $a0, 10
 syscall #Print gap
 
 li $v0, 1
 move $a0, $t2
 syscall #Print second one
 
 li $v0, 10       
 syscall   #End