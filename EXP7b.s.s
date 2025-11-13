.data 
arr: .word 0x2
.text
la x28,arr
addi x5,x0,2
addi x6,x0,0
addi x7,x0,2

lw x2, 0(x28) 
nop
nop
and x4, x2, x5
or x8, x2, x6 
nop
and x9, x4, x2 
sub x1,x6,x7 
