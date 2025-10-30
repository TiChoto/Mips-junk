.data
 array: .word 10, 5, 3, 8, 6, 2  
 size: .word 6                   
 result: .asciiz "Sorted array: " 
 space: .asciiz " "                

.text
.globl main

main:
    la $t0, array         
    lw $t1, size     
    subi $t1, $t1, 1      
    li $t2, 0             

outLoop:
    bge $t2, $t1, print
    li $t3, 0             
    la $t4, array         

inLoop:
    bge $t3, $t1, endIn
    lw $t5, 0($t4)        
    lw $t6, 4($t4)        
    ble $t5, $t6, noSwap
    sw $t6, 0($t4)        
    sw $t5, 4($t4)        

noSwap:
    addi $t4, $t4, 4      
    addi $t3, $t3, 1      
    j inLoop        

endIn:
    addi $t2, $t2, 1      
    j outLoop      

print:
    li $v0, 4             
    la $a0, result  
    syscall
    li $t6, 0             
    la $t7, array
    lw $t1, size    

printLoop:
    bge $t6, $t1, end     
    lw $a0, 0($t7)         
    li $v0, 1             
    syscall
    li $v0, 4             
    la $a0, space         
    syscall
    addi $t7, $t7, 4      
    addi $t6, $t6, 1      
    j printLoop          

end:
    li $v0, 10            
    syscall