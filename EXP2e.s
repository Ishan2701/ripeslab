.data
num: .byte 0xab,0x11,0xaa,0x12,0xaa
.text
la x1,num
li x4,5
addi x3,x0,0
rpt:lbu x2,0(x1)
add x3,x3,x2
addi x1,x1,1
addi x4,x4,-1
bne x4,x0,rpt
sh x3, 3(x1)
nop