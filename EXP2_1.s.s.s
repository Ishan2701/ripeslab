.data
array: .word 0xF, 0x31, 0x7, 0x29, 0x9, 0x21

.text
la x1, array

lw x2, 0(x1)   
lw x3, 4(x1)       
add x2, x2, x3     

lw x3, 8(x1)       
lw x4, 12(x1)      
sub x2, x2, x3     
add x2, x2, x4     
lw x3, 16(x1)      
lw x5, 20(x1)      
add x3, x3, x5     
sub x3, x3, x4     
add x2, x2, x3     

sw x2, 28(x1)      