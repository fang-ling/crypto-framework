.globl relu

.text
# ==============================================================================
# FUNCTION: Performs an inplace element-wise ReLU on an array of ints
# Arguments:
# 	a0 (int*) is the pointer to the array
#	a1 (int)  is the # of elements in the array
# Returns:
#	None
#
# If the length of the vector is less than 1, 
# this function exits with error code 8.
# ==============================================================================

#for i in 0 ..< n
#   if a[i] < 0
#       a[i] = 0    
#
relu:
    # Prologue
    # addi sp, sp, -4
    # sw s0, 0(sp)

    # add s0, a0, x0

    addi t0, x0, 0  # i == 0
    li t2, 4
    j loop_continue # goto test
loop_start:
    
    mul t1, t0, t2
    add t1, t1, a0

    addi t0, t0, 1
    lw t3, 0(t1)  # read a[i]
    bge t3, x0, loop_continue
    sw x0, 0(t1)
    
loop_continue:
    blt t0, a1, loop_start


loop_end:


    # Epilogue

    
	ret