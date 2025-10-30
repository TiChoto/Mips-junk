.data
 array: .word 11, -12, 1235, 708128, 0, 1  
 size: .word 6                   
 result: .asciiz "The second largest element is: " 

.text
.globl main

main:
    la $t0, array         
    lw $t1, size     
    li $t2, -2147483648   #Largest to smallest integer
    li $t3, -2147483648   #Second largest to smallest Integer
    li $t4, 0             

loop:
    bge $t4, $t1, print
    lw $t5, 0($t0)         
    bgt $t5, $t2, update_largest
    bgt $t5, $t3, update_second_largest
    j next

update_largest:
    move $t3, $t2         
    move $t2, $t5         
    j next

update_second_largest:
    move $t3, $t5         
    j next

next:
    addi $t0, $t0, 4       
    addi $t4, $t4, 1       
    j loop        

print:
    li $v0, 4             
    la $a0, result    
    syscall
    move $a0, $t3         
    li $v0, 1            
    syscall

end:
    li $v0, 10            
    syscall