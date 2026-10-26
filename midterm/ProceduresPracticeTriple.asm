# ProceduresPractice.asm
#Samuel Fragello
#Converted to TripleValue and comments added on 10/25/26.
.data
resultLabel: .asciiz "Result: "
newline:     .asciiz "\n"
.text
.globl main
main:
    li $a0, 9 #Argument to be tripled. 
    jal TripleValue
    move $t0, $v0 #Move return value to temporary register in order to execute syscall.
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
TripleValue:
    add $v0, $a0, $a0
    add $v0, $v0, $a0 #Return value of subprogram is in $v0.
    jr $ra
