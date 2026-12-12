# ProceduresPractice.asm
.data
resultLabel: .asciiz "Result: "
newline:     .asciiz "\n"
.text
.globl main
main:
    li $a0, 6
    jal DoubleValue
    move $t0, $v0
    la $a0, resultLabel
    li $v0, 4
    syscall
    move $a0, $t0
    li $v0, 1
    syscall
    la $a0, newline
    li $v0, 4
    syscall
    li $v0, 10
    syscall
DoubleValue:
    add $v0, $a0, $a0
    jr $ra