.data
A: .word 19
.text
la x3,A
lw x5,0(x3) 
addi a0,x0,1
 
loop:blt x5,a0,exit
      addi x5,x5,-9 
      beq x0,x0,loop
exit: beq x5,x0,exit1 
      addi a0, x0,0
exit1: nop
