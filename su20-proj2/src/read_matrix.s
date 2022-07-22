.globl read_matrix

.text
# ==============================================================================
# FUNCTION: Allocates memory and reads in a binary file as a matrix of integers
#   If any file operation fails or doesn't read the proper number of bytes,
#   exit the program with exit code 1.
# FILE FORMAT:
#   The first 8 bytes are two 4 byte ints representing the # of rows and columns
#   in the matrix. Every 4 bytes afterwards is an element of the matrix in
#   row-major order.
# Arguments:
#   a0 (char*) is the pointer to string representing the filename
#   a1 (int*)  is a pointer to an integer, we will set it to the number of rows
#   a2 (int*)  is a pointer to an integer, we will set it to the number of columns
# Returns:
#   a0 (int*)  is the pointer to the matrix in memory
#
# If you receive an fopen error or eof, 
# this function exits with error code 50.
# If you receive an fread error or eof,
# this function exits with error code 51.
# If you receive an fclose error or eof,
# this function exits with error code 52.
# ==============================================================================
read_matrix:

    # Prologue
    addi sp, sp, -28
    sw s0, 0(sp)               # the pointer to string representing the filename
    sw s1, 4(sp)               # a pointer to the number of rows
    sw s2, 8(sp)               # a pointer to the number of columns
    sw s3, 12(sp)              # the file descriptor
    sw s4, 16(sp)              # the pointer to the matrix in memory
    sw s5, 20(sp)              # save the # of entries
    sw ra, 24(sp)

    # save s0, s1, s2
    mv s0, a0      
    mv s1, a1
    mv s2, a2

    # call fopen
    mv a1, s0
    li a2, 0
    jal ra, fopen
    li t0, -1
    beq a0, t0, exit_50

    # store fd in s3
    mv s3, a0

    # read first 4 bytes
    mv a1, s3
    mv a2, s1
    li a3, 4
    jal ra, fread   # read rows
    bne a0, a3, exit_51
    
    # read second 4 bytes
    mv a1, s3
    mv a2, s2
    li a3, 4
    jal ra, fread   # read cols
    bne a0, a3, exit_51

    # allocates buffer
    lw t1, 0(s1)
    lw t2, 0(s2)
    mul a0, t1, t2
    slli a0, a0, 2
    # store # of bytes in s5
    mv s5, a0
    jal ra, malloc
    beq x0, a0, exit_48
    mv s4, a0

    #read rest
    mv a1, s3
    mv a2, s4
    mv a3, s5
    jal ra, fread
    bne a0, a3, exit_51

    mv a1, s3
    jal ra, fclose
    bne a0, x0, exit_52

    # set return value
    mv a0, s4

    # Epilogue
    lw s0, 0(sp)
    lw s1, 4(sp)
    lw s2, 8(sp)
    lw s3, 12(sp)
    lw s4, 16(sp)
    lw s5, 20(sp)
    lw ra, 24(sp)
    addi sp, sp, 28

    ret

exit_48:
    li a1, 48
    j exit2

exit_50:
    li a1, 50
    j exit2

exit_51:
    li a1, 51
    j exit2

exit_52:
    li a1, 52
    j exit2