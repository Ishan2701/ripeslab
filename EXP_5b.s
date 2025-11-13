.data
data_array: .word 25,56,30,10,20
array_len:  .word 5

max: .word 0
min: .word 0

.text
.globl main
main:
    la   x8, data_array
    lw   x9, array_len    
    beq  x9,x0, exit
    lw   x18, 0(x8)
    lw   x19, 0(x8)    
    li   x5, 1
loop_start:
    bge  x5, x9, store_results
    slli x6, x5, 2
    add  x6, x8, x6
    lw   x7, 0(x6)
    ble  x7, x18, check_min
    mv   x18, x7
check_min:
    bge  x7, x19, loop_continue
    mv   x19, x7
loop_continue:
    addi x5, x5, 1
    j    loop_start
store_results:
    la   x6, max
    sw   x18, 0(x6)    
    la   x6, min
    sw   x19, 0(x6)
exit:nop