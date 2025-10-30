.data
array: .word 3, 6, 9, 12, 15, 18  
size: .word 6                   
result: .asciiz "Reversed array is like: " 
space: .asciiz " "                

.text
.globl main

main:
    la $t0, array         
    lw $t1, size     
    move $t2, $t0          
    sll $t3, $t1, 2       
    add $t3, $t0, $t3      
    subi $t3, $t3, 4       

loop:
    bge $t2, $t3, print
    lw $t4, 0($t2)         
    lw $t5, 0($t3)        
    sw $t5, 0($t2)        
    sw $t4, 0($t3)         
    addi $t2, $t2, 4       
    subi $t3, $t3, 4     
    j loop        

print:
    li $v0, 4             
    la $a0, result     
    syscall
    li $t6, 0            
    la $t7, array          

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