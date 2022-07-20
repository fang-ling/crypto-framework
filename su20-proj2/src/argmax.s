.globl argmax

.text
# =================================================================
# FUNCTION: Given a int vector, return the index of the largest
#	element. If there are multiple, return the one
#	with the smallest index.
# Arguments:
# 	a0 (int*) is the pointer to the start of the vector
#	a1 (int)  is the # of elements in the vector
# Returns:
#	a0 (int)  is the first index of the largest element
#
# If the length of the vector is less than 1, 
# this function exits with error code 7.
# =================================================================

# var max = 0
# var ans = 0
# for i in 0 ..< n {
#     if a[i] > max {
#         max = a[i]
#         ans = i
#     }
# }
# return ans

argmax:

    # Prologue
    # mv t0, a0
    li t0, 0        # var i = 0
    lw t1, 0(a0)        # var max = a[0]
    li t2, 0        # var ans = 0
    li t3, 4        # s = 4
    j loop_continue # goto loop_cont
loop_start:
    mul t4, t0, t3  # t4 = t0 * t3 
    add t4, t4, a0  # t4 = t4 + a0
    lw t4, 0(t4)
    addi t0, t0, 1            # i += 1
    bge t1, t4, loop_continue  # if a[i] <= max, cont
    mv t1, t4
    addi t2, t0, -1


loop_continue:
    blt t0, a1, loop_start  # if <, continue


loop_end:
    
    mv a0 t2
    # Epilogue


    ret