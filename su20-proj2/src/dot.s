.globl dot

.text
# =======================================================
# FUNCTION: Dot product of 2 int vectors
# Arguments:
#   a0 (int*) is the pointer to the start of v0
#   a1 (int*) is the pointer to the start of v1
#   a2 (int)  is the length of the vectors
#   a3 (int)  is the stride of v0
#   a4 (int)  is the stride of v1
# Returns:
#   a0 (int)  is the dot product of v0 and v1
#
# If the length of the vector is less than 1, 
# this function exits with error code 5.
# If the stride of either vector is less than 1,
# this function exits with error code 6.
# =======================================================

#var sum = 0
#for i in 0 ..< n {
#    sum += a[i * s1] * b[i * s2];
#}
#return sum

dot:

    # Prologue
    li t0, 0  # var i = 0
    li t1, 0  # var sum = 0
    li t2, 4  # sizeof(int) = 4;
    j loop_continue
loop_start:

    mul t3, t0, t2  # i * sizeof(int)
    mul t4, t3, a3  # i * sizeof(int) * s1
    mul t3, t3, a4  # i * sizeof(int) * s2
    add t4, t4, a0  # i * sizeof(int) * s1 + a0
    add t3, t3, a0  # i * sizeof(int) * s2 + a1
    lw t4, 0(t4)
    lw t3, 0(t3)
    mul t3, t3, t4
    add t1, t1, t3
    addi t0, t0, 1
loop_continue:
    blt t0, a2, loop_start

loop_end:


    # Epilogue
    mv a0, t1
    
    ret