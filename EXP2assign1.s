.data 
array: .word 0xF,0x31,0x7,0x29,0x9,0x21 
.text 
la x1,array 
lw x2,0(x1) 
lw x3,4(x1)
lw x4,8(x1)
lw x5,12(x1)
lw x6,16(x1)
lw x7,20(x1)
add x8,x2,x3
sub x9,x4,x5
add x10,x6,x7
sub x11,x8,x9
sub x12,x10,x5 
add x13,x11,x12
sw x13,28(x1)
