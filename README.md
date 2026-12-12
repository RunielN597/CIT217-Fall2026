CIT-217 Computer Organization
Fall 2026
This repository contains my work for CIT-217.
Some files are test or starter files, and others are programs completed as assignments. 

This was a course that taught me the basics of MIPS Assembly Language. 
I learned to construct simple assembly language programs, about registers, directives, 
values, syscalls, arithmatic, bitwise operations, jump instructions, among other low-level
programming subjects.

I hope learning an assembly language will make concepts like pointers and memory easier to
understand once I move back to learning C++ next semester. I always wanted to learn "how
computers worked" at a low level, and though I have little experience outside of class, 
it's nice to know a low-level assembly language (without having to resort to machine code). 
I want to learn more about Linux, RISC-V processors (which is similar to MIPS from my 
understanding), and C/C++. 

Some notable programs in this repo are: 

ProceduresPracticeDouble.asm
ProceduresPracticeTriple.asm
MemoryPractice.asm
MemoryPractice1.asm
MemoryPractice12.asm

These are all programs from my midterm.

CIT217_HW5_Number_Analyzer.asm

This program took in an integer and determined its sign and parity, as well as used a sentinel
value to check whether the user wanted to continue the program or exit. 

5_x_15_bit_shifts_addition.asm

This was a simple example of using bit shifts and addition to multiply numbers by powers of 2
and addition.

int_division.asm

A simple division example.

polynomial.asm

This program calculated the answer for a given polynomial expression.

twos_comp_xor_add.asm

This showed a little trick to calculate the two's compliment of an integer; XOR it with the
maximum integer value (0xFFFF...) and then add 1 to the result. 
