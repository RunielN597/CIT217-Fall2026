# ================================================================
# CIT-217 | Homework 5: MIPS Control Flow Programming Challenge
# Choose ONE: Number Analyzer / Student Grade Tracker / ATM
#
# Student name: ______________________________
# Selected project: __________________________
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
welcomeMsg: .asciiz "CIT-217 Homework 5 - Control Flow\n"
demoPrompt: .asciiz "DEMO: Enter an integer: "
demoResult: .asciiz "You entered: "
newline:    .asciiz "\n"

# TODO: Add messages or data labels required by YOUR selected option.

.text
.globl main
main:
    # Display welcome message (syscall 4 = print string).
    li   $v0, 4
    la   $a0, welcomeMsg
    syscall

    # --- DEMO INPUT/OUTPUT ONLY: replace with your project code ---
    li   $v0, 4
    la   $a0, demoPrompt
    syscall

    li   $v0, 5          # syscall 5 = read integer
    syscall
    move $t0, $v0        # demo value; plan register roles for YOUR project

    li   $v0, 4
    la   $a0, demoResult
    syscall

    li   $v0, 1          # syscall 1 = print integer
    move $a0, $t0
    syscall

    li   $v0, 4
    la   $a0, newline
    syscall
    # --- END DEMO ---

    # TODO: Replace the demo with ONE of the following:
    # OPTION 1: Loop until sentinel 9999; decide sign and parity.
    # OPTION 2: Validate count and grades; accumulate and average;
    #           determine letter grade.
    # OPTION 3: Show menu in a loop; validate transaction; update balance.
    #
    # TODO: Add your own labels, branch instructions, and loop(s).
    # TODO: Ensure every control-flow path eventually reaches exit.

exit_program:
    li   $v0, 10         # syscall 10 = terminate program
    syscall
