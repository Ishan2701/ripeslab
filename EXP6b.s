 .data 
 ary: .word 0x12000000,5
.text 
     li x7,-1 
     beq x5,x7, exit
     la x8,ary 
     lw sp,0(x8) 
     lw x10,4(x8)
     
fact:addi sp,sp,-8 
	 sw   x1,4(sp) 
	 sw   x10,0(sp) 
	 addi x5,x10,-1 
	 bge  x5,x0,L1 
	 addi x10,x0,1 
	 addi sp,sp,8 
     jr  (x1) 
       
L1: addi x10,x10,-1 

	 jal  x1,fact 
	 addi x6,x10,0  
	 lw   x10,0(sp) 
	 lw   x1,4(sp) 
	 addi sp,sp,8 
	 mul  x10,x10,x6 
	 jr (x1) 

exit:
    sw   x10,8(x8)
    nop 
