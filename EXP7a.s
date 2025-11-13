.data
arr: .word 0x2
.text
la x3,arr
addi x5,x0,2
addi x6,x0,0
addi x7,x0,2
#nop
#add x1,x2,x3 
#nop
#nop
#sub x4,x1,x5 
#lw x1, 0(x2) 
#nop
#nop
#sub x4, x1, x5 

#sub x1, x2, x3 
#nop
#nop
#and x12, x1, x5 
#or x13, x6, x1 
#nop
#add x14, x12, x1 
#nop
#nop
#sw x14,100(x13) 

lw x1, 0(x3) 
nop
nop
and x4, x1, x5
or x8, x1, x6
nop 
and x9, x4, x1 
sub x2,x7,x6 
