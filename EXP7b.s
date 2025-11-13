.data 
arr: .word 0x2
.text
la x3,arr
addi x5,x0,2
addi x6,x0,0
addi x7,x0,2

 lw x2, 20(x3) 
and x4, x2, x5 
or x8, x2, x6 
and x9, x4, x2 
sub x3,x6,x7 

