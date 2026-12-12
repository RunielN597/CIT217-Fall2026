#This is a program to print a polynomial expression for Homework 4.
#Sam Fragello
#10/12/26

.data

numberPrompt: .asciiz "Enter a number: "
numberMessage: .asciiz "The answer is: "

.text
.globl main

main:
#Print number message:
	li $v0, 4
	la $a0, numberPrompt
	syscall
#Read number from user:
	li $v0, 5
	syscall
#Calculate expression:
	#x^3:
	move $t0, $v0 #Save 'x' value in t0 for later
	mul $t1, $t0, $t0 #x^2 goes in t1.
	mul $t1, $t1, $t0 #x^3 is in t1 now.
	#2x^2:
	mul $t2, $t0, $t0 #x^2 is in t2 now.
	mul $t2, $t2, 2   #2x^2 is in t2 now. 
	#3x:
	mul $t3, $t0, 3   #3x is in t3 now.
	#4:
	li $t4, 4
	
	#Add together to get final answer:
	add $t5, $t1, $t2 #t5 has x^3 + 2x^2.
	add $t6, $t3, $t4 #t6 has 3x + 4.
	add $t7, $t5, $t6 #t7 has answer.
	
#Print message and answer:
	li $v0, 4
	la $a0, numberMessage
	syscall
	
	li $v0, 1
	move $a0, $t7
	syscall
	
#Exit:
	li $v0, 10
	syscall
	

