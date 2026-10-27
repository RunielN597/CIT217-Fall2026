# MemoryPractice.asm
.data
.align 2
score:       .word 10
bonus:       .word 3
resultLabel: .asciiz "Updated score: "
newline:     .asciiz "\n"
.text
.globl main
main:
    la $t0, score
    lw $t1, 0($t0) # TODO 1: Load score into $t1 using 0($t0).
    addi $t1, $t1, 5
    sw $t1, 0($t0) # TODO 2: Store $t1 into score using 0($t0).
    lw $t2, 0($t0) # TODO 3: Reload score into $t2 using 0($t0).
    
    la $a0, resultLabel
    li $v0, 4
    syscall
    move $a0, $t2 # TODO 4: Put the reloaded value in $a0.
    li $v0, 1
    syscall
    la $a0, newline
    li $v0, 4
    syscall
    li $v0, 10
    syscall