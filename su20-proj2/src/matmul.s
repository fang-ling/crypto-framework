.globl matmul

.text
# =======================================================
# FUNCTION: Matrix Multiplication of 2 integer matrices
# 	d = matmul(m0, m1)
#   The order of error codes (checked from top to bottom):
#   If the dimensions of m0 do not make sense, 
#   this function exits with exit code 2.
#   If the dimensions of m1 do not make sense, 
#   this function exits with exit code 3.
#   If the dimensions don't match, 
#   this function exits with exit code 4.
# Arguments:
# 	a0 (int*)  is the pointer to the start of m0 
#	a1 (int)   is the # of rows (height) of m0
#	a2 (int)   is the # of columns (width) of m0
#	a3 (int*)  is the pointer to the start of m1
# 	a4 (int)   is the # of rows (height) of m1
#	a5 (int)   is the # of columns (width) of m1
#	a6 (int*)  is the pointer to the the start of d
# Returns:
#	None (void), sets d = matmul(m0, m1)
# =======================================================

#for i in 0 ..< a1 {
#    for j in 0 ..< a5 {
#        d[i][j] = 0
#        for k in 0 ..< a2 {
#            d[i][j] += a[i][k] * b[k][j]
#        }
#    }
#}

# T D[R][C]
# &D[i][j] = X_D + L(C * i + j)

matmul:

    # Error checks
    bge x0, a1, exit_2  # 0 >= # of rows of m0 
    bge x0, a2, exit_2  # 0 >= # of cols of m0
    bge x0, a4, exit_3  # 0 >= # of rows of m1
    bge x0, a5, exit_3  # 0 >= # of cols of m1
    bne a2, a4, exit_4  # the dimensions don't match
    # Prologue

    #addi sp, sp, -4
    #sw a0, 0(sp)
    #mv s0, a0

    li t0, 0  # i = 0
    j outer_loop_continue
outer_loop_start:

    li t1, 0  # j = 0
    j inner_loop_continue
inner_loop_start:

    li t2, 0         # k = 0
    # t4: d[i][j]
    mul t4, t0, a5   # t4 = t0 * a5
    add t4, t4, t1   # t4 = t0 * a5 + t1
    slli t4, t4, 2   # t4 *= 4
    add t4, t4, a6   # t4 += x_d

    li t5, 0         # t5 = 0

    j k_loop_continue
k_loop_start:

    mul t6, t0, a2   # t6 = t0 * a2
    add t6, t6, t2   # t6 = t0 * a2 + t2, i * a_2 + k
    slli t6, t6, 2   # t6 *= 4
    add t6, t6, a0   # t6 += x_a
    lw t6, 0(t6)     # a[i][k]

    mul t3, t2, a5   # t3 = t2 * a5, k * a5
    add t3, t3, t1   # t3 = t3 * a5 + t1, k * a5 + j
    slli t3, t3, 2   # t3 *= 4
    add t3, t3, a3   # t3 += x_b
    lw t3, 0(t3)     # b[k][j]

    mul t3, t3, t6
    add t5, t5, t3

    addi t2, t2, 1   # t2 += 1, k += 1
k_loop_continue:
    blt t2, a2, k_loop_start
    sw t5, 0(t4)
    addi t1, t1, 1   # j += 1
inner_loop_continue:
    blt t1, a5, inner_loop_start
    addi t0, t0, 1   # i += 1r
outer_loop_continue:
    blt t0, a1, outer_loop_start
    # Epilogue
    #sw a0, 0(sp)
    #mv a0, s0
    
    ret

exit_2:
    li a1, 2
    j exit2

exit_3:
    li a1, 3
    j exit2

exit_4:
    li a1, 4
    j exit2