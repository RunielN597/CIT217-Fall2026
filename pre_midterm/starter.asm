# CIT-217 - First MIPS Program
# Completed by Samuel Fragello on 09/19/26.
#
# Goal:
#   Practice using the .data and .text sections, strings,
#   registers, and basic MARS syscalls for input and output.
#
# Program Requirements:
#   1. Display a welcome message.
#   2. Ask the user to enter their name.
#   3. Read the name as a string.
#   4. Ask the user to enter a favorite number.
#   5. Read the number as an integer.
#   6. Display the user's name and favorite number.
#
# Program completed; TODO comments replaced with personal comments.
.data

welcome:        .asciiz "Welcome to my first MIPS program!\n\n"
namePrompt:     .asciiz "Enter your name: "
numberPrompt:   .asciiz "Enter your favorite number: "
helloMessage:   .asciiz "\nHello, "
numberPrompt:   .asciiz "Enter your favorite number: "
newline:        .asciiz "\n"

# Space reserved for the name entered by the user.
# 64 bytes allows room for a reasonably short name.
nameBuffer:     .space 64


.text
.globl main

main:
#Print welcome message:
     li $v0, 4
     la $a0, welcome
     syscall
#Print name prompt:
     la $a0, namePrompt
     syscall
#Read user's name into nameBuffer:
     li $v0, 8
     la $a0, nameBuffer
     li $a1, 64
     syscall #v0 = 8 still; user's name is written to nameBuffer
#Print number prompt: 
     li $v0, 4
     la $a0, numberPrompt
     syscall
#Read integer from the keyboard:
     li $v0, 5
     syscall
#Move integer from v0 to t0 for later use:
     move $t0, $v0
#Print hello message:
     li $v0, 4
     la $a0, helloMessage
     syscall
#Print user's name stored in nameBuffer:
     la $a0, nameBuffer
     syscall
#Print number message: 
     la $a0, numberMessage
     syscall
#Print favorite number:
     li $v0, 1
     move $a0, $t0 #number needs moved from t0 to a0 in order to be printed.
     syscall
#Print newline:
     li $v0, 4
     la $a0, newline
     syscall
#Cleanly exit the program:
    li $v0, 10
    syscall
