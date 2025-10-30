.data
 arr: .space 21
 
.text
main:
 li $t3, 3
 li $t4, 7
 li $t5, 1723 
 li $t6, 49
 li $t7, 126 #Numbers to store
 
 sw $t3, arr($zero)   
 sw $t4, arr+4($zero) 
 sw $t5, arr+8($zero)  
 sw $t6, arr+12($zero) 
 sw $t7, arr+16($zero)  #Stores numbers into array indexes
 
 li $t0, 0 #Index
 lw $t1, arr($zero) #Lets say number at arr[0] is maximum element, if there is something more than it becomes next maximum
 
 while: #While loop
   bgt $t0, 16, exit #if t0 > 16 then we exit
   lw $t2, arr($t0)
   bgt $t2, $t1, max #Finds whether number is bigger and goes to max
   addi $t0, $t0, 4 #Iterates by 4
   j while #Repeat
   
 max:
   move $t1, $t2
   addi $t0, $t0, 4 #Iterate by 4
   j while 
   
 exit:
   li $v0, 1
   move $a0, $t1
   syscall #We print maximum
   li $v0, 10
   syscall
    
 
 
 
 
 
 