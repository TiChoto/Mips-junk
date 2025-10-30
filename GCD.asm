.data
    first:    .asciiz "Enter first integer: "
    second:    .asciiz "Enter second integer: "
    result: .asciiz "GCD is: "

.text
.globl main
main:
    li $v0, 4
    la $a0, first
    syscall
    li $v0, 5
    syscall
    move $t0, $v0

    li $v0, 4
    la $a0, second
    syscall
    li $v0, 5
    syscall
    move $t1, $v0
    
loop:
    beqz $t1, end
    div $t0, $t1
    move $t0, $t1
    mfhi $t1
    j loop

end:
    li $v0, 4
    la $a0, result
    syscall
    move $a0, $t0
    li $v0, 1
    syscall

    li $v0, 10
    syscall