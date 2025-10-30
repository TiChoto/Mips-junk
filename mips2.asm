.data
 arr: .space 21 #20 byte for 5 integers, since 1 integer is 4 bytes, I added one more byte just in case
 
.text
 li $t1, 8 # Third element in massives are "2", which is 8 in bytes
 li $t2, 10 #Value to store in arr[2]
 sw $t2, arr($t1) #Store 10 at 8(2)
 lw $t3, arr($t1) #Load arr[2] in t3
 addi $t3, $t3, 5  #add 5 to 10
 sw $t3, arr($t1) #Store 100 to arr[2]
 li $v0, 1
 lw $a0, arr($t1)
 syscall #Print vallue of arr[2]
 
 
 