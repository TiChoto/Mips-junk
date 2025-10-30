.data
    A: .word 1, 2, 3, 4, 5
    B: .word 6, 7, 8, 9, 10
    C: .space 20
    size: .word 5
    space: .asciiz " "

.text
.globl main

main:
    la $t0, A
    la $t1, B
    la $t2, C
    lw $t3, size
    li $t4, 0

loop:
    bge $t4, $t3, print
    lw $t5, 0($t0)
    lw $t6, 0($t1)
    add $t7, $t5, $t6
    sw $t7, 0($t2)
    addi $t0, $t0, 4
    addi $t1, $t1, 4
    addi $t2, $t2, 4
    addi $t4, $t4, 1
    j loop

print:
    la $t2, C
    li $t4, 0

printLoop:
    bge $t4, $t3, end
    lw $a0, 0($t2)
    li $v0, 1
    syscall
    li $v0, 4
    la $a0, space
    syscall
    addi $t2, $t2, 4
    addi $t4, $t4, 1
    j printLoop

end:
    li $v0, 10
    la $a0, 11
    syscall
    li $v0, 10
    syscall