.data
a: .word 1, 2, 3, 4, 5, 6, 7, 8, 9, 10
b: .word 10, 9, 8, 7, 6, 5, 4, 3, 2, 1
c: .word 0
.text

    li x5, 0                # i = 0
    la x6, a                # x6 = address of a[i]
    la x7, b                # x7 = address of b[i]
    la x8, c                # x8 = address of c[i]
    li x9, 0                # x9 = c[i-1] (initially 0)

loop:
    lw x10, 0(x6)           # x10 = a[i]
    lw x11, 0(x7)           # x11 = b[i]
    mul x12, x10, x11       # x12 = a[i] * b[i]
    add x12, x12, x9        # x12 = result + c[i-1]
    sw x12, 0(x8)           # store result in c[i]
    mv x9, x12              # update c[i-1]

    addi x5, x5, 1          # i++
    addi x6, x6, 4          # a++
    addi x7, x7, 4          # b++
    addi x8, x8, 4          # c++
    li x13, 10
    blt x5, x13, loop       # loop if i < 10
