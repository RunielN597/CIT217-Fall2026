#CIT-217 Integer Division Program
#Samuel Fragello
#10/12/26

.data

	numberMessageX:  .asciiz "Enter x: "
	numberMessageY:  .asciiz "Enter y: "
	numberMessageAns:  .asciiz "The answer is: "
	
.text
.globl main

main: 
#Print number message for x:
	li $v0, 4
	la $a0, numberMessageX
	syscall
#Read x from user:
	li $v0, 5
	syscall
	move $t0, $v0 #x = $t0
#Print number message for y:
	li $v0, 4
	la $a0, numberMessageY
	syscall
#Read y from user:
	li $v0, 5
	syscall
	move $t1, $v0 #y = $t1
#Calculate expression:
	#4x:
	mul $t2, $t0, 4 #t2 = 4x
	#4x / 3:
	li $s0, 3 #need divisor in a register; can't divide by immediate(?)
	div $t2, $s0
	mflo $t3 #Move answer from lo register to t3; t3 = (4x / 3)
	#(4x / 3) * y:
	mul $t4, $t3, $t1 #t4 holds answer
	
#Print answer message:
	li $v0, 4
	la $a0, numberMessageAns
	syscall
#Print answer:
	li $v0, 1
	move $a0, $t4
	syscall
#Exit:
	li $v0, 10
	syscall
	