#CIT-217 Multiply by 15 with Bit Shift and Add Program
#Samuel Fragello
#10/12/26

.data

	numberPrompt:   .asciiz "Enter an integer: "
	numberMessage:   .asciiz " multiplied by 15 is: "
	verifyPrompt: .asciiz "Verified Answer: "
	newline: .asciiz "\n"
.text
.globl main

main:

#Print integer prompt:
    li $v0, 4
    la $a0, numberPrompt
    syscall
#Read integer:
	li $v0, 5
	syscall
	move $t0, $v0 #integer is in t0
	move $t1, $t0 #Need another copy of value
	move $t2, $t1 #And another!
#Multiply by 15:
	sll $t0, $t0, 3 #Multiply value by 8
	sll $t1, $t1, 2 #Multiply value by 4
	add $t3, $t0, $t1 #t3 has 12 times the value inside
	add $t3, $t3, $t2 #13 copies
	add $t3, $t3, $t2 #14 copies
	add $t3, $t3, $t2 #15 copies! Done!
	
#Verify: 
	li $s0, 15
	mul $t4, $t2, $s0 #t4 has number * 15; so does t3
	
#Print:
	li $v0, 1
	move $a0, $t2
	syscall
	
	li $v0, 4
	la $a0, numberMessage
	syscall
	
	li $v0, 1
	move $a0, $t3
	syscall
	
	li $v0, 4
	la $a0, newline
	syscall
	
	li $v0, 4
	la $a0, verifyPrompt
	syscall
	
	li $v0, 1
	move $a0, $t4
	syscall
#Exit:
	li $v0, 10
	syscall
	
	