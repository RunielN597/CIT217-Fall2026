#CIT-217 Two's Compliment with XOR and ADD
#Samuel Fragello
#10/12/26
.data
numberPrompt:   .asciiz "Enter an integer: "
numberMessage:   .asciiz "Integer's Two's Compliment is: "

.text
.globl main

main:
	#Print number prompt:
	li $v0, 4
	la $a0, numberPrompt
	syscall
#Read integer from user:
	li $v0, 5
	syscall
	move $t0, $v0 #integer is in $t0
#Calculate Two's Compliment:
	li $t1, 0xffffffff #XOR with the maximum value functions as NOT
	xor $t2, $t1, $t0 #t2 has inverted integer	
#Add 1 to value:
	addi $t2, $t2, 1	#Done with 2's compliment.

#Print message and value:
	li $v0, 4
	la $a0, numberMessage
	syscall

	li $v0, 1
	move $a0, $t2
	syscall
#Exit:
	li $v0, 10
	syscall

	
	
	
	
