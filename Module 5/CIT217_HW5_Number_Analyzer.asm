# ================================================================
# CIT-217 | Homework 5: MIPS Control Flow Programming Challenge
# Choose ONE: Number Analyzer / Student Grade Tracker / ATM
#
# Student name: Samuel Fragello
# Selected project: Number Analyzer
#
# INSTRUCTIONS:
# 1. Keep the .data and .text sections and main label.
# 2. Replace the small DEMO below with YOUR selected project's logic.
# 3. You must implement decisions (branches) and at least one loop.
# 4. Use comments to explain register roles and control flow.
# 5. Test at least four meaningful inputs/paths.
# 6. Save using a descriptive filename for your GitHub portfolio.
#
# This STARTER intentionally does not implement any project logic.
# ================================================================

.data
welcomeMsg: .asciiz "CIT-217 Homework 5 - Number Analyzer\n"
numberPrompt: .asciiz "Enter an integer (9999 to exit): "
demoResult: .asciiz "You entered: "
newline:    .asciiz "\n"
goodbye: .asciiz "Goodbye! Thanks for using Number Analyzer. :)"

sign: .asciiz "Sign: "
parity: .asciiz "Parity: "

odd: .asciiz "Odd"
even: .asciiz "Even"

zero: .asciiz "Zero"
positive: .asciiz "Positive"
negative: .asciiz "Negative"


.text
.globl main
main:
    # Display welcome message (syscall 4 = print string).
    li   $v0, 4
    la   $a0, welcomeMsg
    syscall

choice:
    li   $v0, 4
    la   $a0, numberPrompt
    syscall

    li   $v0, 5          # syscall 5 = read integer
    syscall
    move $s1, $v0
    
    
    li $t9, 9999
    beq $t9, $s1, exit_program #If sentinel value, jump to ending message.

    li   $v0, 4
    la   $a0, demoResult
    syscall

    li   $v0, 1          # syscall 1 = print integer
    move $a0, $s1
    syscall

    li   $v0, 4
    la   $a0, newline
    syscall

	la $a0, sign
	syscall			#Print Sign message
check_sign:	
	sgt $t2, $s1, $zero #t2 is 1 if s1 is positive/zero; 0 if negative
	
	beq $s1, $zero, is_zero #if t2 == 0, print it
print_sign:
	beq $t2, $zero, minus #if t2 is negative, print it
	
	plus:
		la $a0, positive
		syscall
		la $a0, newline
		syscall
		j done_sign
	
	minus:
		la $a0, negative
		syscall
		la $a0, newline
		syscall
	
	done_sign: 
		j check_parity
	
	is_zero:
		la $a0, zero
		syscall
		la $a0, newline
		syscall

check_parity:
	la $a0, parity
	syscall			#Print Parity message
	
	move $t3, $s1 #Need value in temp register to determine parity
	
	li $t4, 2
	div $t3, $t4
	mfhi $t3 #t3 is 1 if s1 was odd; 0 if even

print_parity:
	beq $t3, $zero, even_number #if t3 is even, print it
	
	odd_number:
		la $a0, odd
		syscall
		la $a0, newline
		syscall
		j done_parity
	
	even_number:
		la $a0, even
		syscall
		la $a0, newline
		syscall
	
	done_parity:
		j choice
	
exit_program:
    # Display goodbye message (syscall 4 = print string).
    li   $v0, 4
    la   $a0, goodbye
    syscall
    
    li   $v0, 10         # syscall 10 = terminate program
    syscall
