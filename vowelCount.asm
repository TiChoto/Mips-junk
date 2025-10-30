.data
    string: .asciiz "Enter string: "
    buffer: .space 256
    vowels: .asciiz "aeiouAEIOU"
    result: .asciiz "Number of vowels: "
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
    la $t1, vowels
    li $t2, 0

loop:
    lb $t3, 0($t0)
    beqz $t3, end
    la $t1, vowels
    li $t4, 0

vowelCheck:
    lb $t5, 0($t1)
    beqz $t5, nextChar
    beq $t3, $t5, foundVowel
    addi $t1, $t1, 1
    j vowelCheck

foundVowel:
    addi $t2, $t2, 1

nextChar:
    addi $t0, $t0, 1
    j loop

end:
    li $v0, 4
    la $a0, result
    syscall

    move $a0, $t2
    li $v0, 1
    syscall

    li $v0, 10
    syscall