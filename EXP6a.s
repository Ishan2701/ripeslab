.data
ary: .word 5        
    .text
    la   x8, ary    
    lw   x10, 0(x8) 

fact:
    li   x11, 1 
    sw   x11,4(x8)
loop:
    beq  x10, x0, exit 
    mul  x11, x11, x10 
    addi x10, x10, -1  
    j    loop      

exit:nop               