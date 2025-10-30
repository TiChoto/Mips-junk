.data
    array: .word -764, 12, 8, 3, 172, 91, 221230
    size: .word 7
    result: .asciiz "The maximum value is: "

.text
.globl main
main:
    la $t0, array
    lw $t1, size
    lw $t2, 0($t0) 
    li $t3, 1

max:
    bge $t3, $t1, print
    lw $t4, 4($t0)
    ble $t4, $t2, next
    move $t2, $t4

next:
    addi $t0, $t0, 4
    addi $t3, $t3, 1
    j max

print:
    li $v0, 4
    la $a0, result
    syscall

    move $a0, $t2
    li $v0, 1
    syscall

    li $v0, 10
    syscall