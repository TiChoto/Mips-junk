.data
.text
main:
    li $t0, 30      
    li $t1, 60       
    jal addition #Jump to addition 
    move $a0, $v0  

    
    li $v0, 1  
    syscall #Print   

    li $v0, 10       
    syscall   #Exit program

addition:
    add $v0, $t0, $t1 
    jr $ra #Return 