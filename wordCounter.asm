.data
 string: .asciiz "Enter a string: " 
 result: .asciiz "Number of words: " 
 buffer: .space 256             

.text
.globl main

main:
    li $v0, 4             
    la $a0, string
    syscall

    li $v0, 8             
    la $a0, buffer        
    li $a1, 256           
    syscall

    la $t0, buffer        
    li $t1, 0             
    li $t2, 0             

loop:
    lb $t3, 0($t0)        
    beqz $t3, endLoop 
    beq $t3, 32, increm
    bne $t2, 0, nextChar 
    addi $t1, $t1, 1      
    li $t2, 1             
    j nextChar           

increm:
    li $t2, 0             

nextChar:
    addi $t0, $t0, 1      
    j loop                

endLoop:
    li $v0, 4             
    la $a0, result
    syscall
    move $a0, $t1         
    li $v0, 1             
    syscall

end:
    li $v0, 10            
    syscall