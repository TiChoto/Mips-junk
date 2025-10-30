.data
    string:     .asciiz "Enter a string: "
    buffer:     .space 256
    result:     .asciiz "Modified string: "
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
    
loop:
    lb $t1, 0($t0)
    beqz $t1, end
    li $t2, 97
    li $t3, 122
    blt $t1, $t2, nextChar
    bgt $t1, $t3, nextChar
    sub $t1, $t1, 32
    sb $t1, 0($t0)

nextChar:
    addi $t0, $t0, 1
    j loop

end:
    li $v0, 4
    la $a0, result
    syscall
    li $v0, 4
    la $a0, buffer
    syscall
    li $v0, 10
    syscall