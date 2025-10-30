.data
 string: .asciiz "Enter a string: " 
 isPal: .asciiz "Palindrome" 
 notPal: .asciiz "Not a palindrome" 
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
    move $t1, $t0         

findEnd:
    lb $t2, 0($t1)        
    beqz $t2, endFound     
    beq $t2, 10, endFound  
    addi $t1, $t1, 1      
    j findEnd           

endFound:
    subi $t1, $t1, 1      

checkPal:
    bge $t0, $t1, isPalindrome
    lb $t2, 0($t0)        
    lb $t3, 0($t1)        
    bne $t2, $t3, notPalindrome
    addi $t0, $t0, 1      
    subi $t1, $t1, 1      
    j checkPal    

isPalindrome:
    li $v0, 4             
    la $a0, isPal    
    syscall
    j end                 

notPalindrome:
    li $v0, 4             
    la $a0, notPal
    syscall

end:
    li $v0, 10            
    syscall