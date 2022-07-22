.globl write_matrix

.text
# ==============================================================================
# FUNCTION: Writes a matrix of integers into a binary file
#   If any file operation fails or doesn't write the proper number of bytes,
#   exit the program with exit code 1.
# FILE FORMAT:
#   The first 8 bytes of the file will be two 4 byte ints representing the
#   numbers of rows and columns respectively. Every 4 bytes thereafter is an
#   element of the matrix in row-major order.
# Arguments:
#   a0 (char*) is the pointer to string representing the filename
#   a1 (int*)  is the pointer to the start of the matrix in memory
#   a2 (int)   is the number of rows in the matrix
#   a3 (int)   is the number of columns in the matrix
# Returns:
#   None
#
# If you receive an fopen error or eof, 
# this function exits with error code 53.
# If you receive an fwrite error or eof,
# this function exits with error code 54.
# If you receive an fclose error or eof,
# this function exits with error code 55.
# ==============================================================================
write_matrix:

    # Prologue
    addi sp, sp, -28
    sw s0, 0(sp)       # the pointer to string representing the filename
    sw s1, 4(sp)       # the pointer to the matrix in memory
    sw s2, 8(sp)       # # of rows
    sw s3, 12(sp)      # # of columns
    sw s4, 16(sp)      # the file descriptor
    sw s5, 20(sp)
    sw ra, 24(sp)

    # save s0, s1, s2, s3
    mv s0, a0
    mv s1, a1
    mv s2, a2
    mv s3, a3

    # call fopen
    mv a1, s0
    li a2, 1
    jal ra, fopen
    blt a0, x0, exit_53
    # store fd in s4
    mv s4, a0

    # write first 4 bytes
    mv a1, s4
    addi sp, sp, -4
    sw s2, 0(sp)
    mv a2, sp
    addi sp, sp, 4
    li a3, 1
    li a4, 4
    jal ra, fwrite
    bne a0, a3, exit_54

    # write second 4 bytes
    mv a1, s4
    addi sp, sp, -4
    sw s3, 0(sp)
    mv a2, sp
    addi sp, sp, 4
    li a3, 1
    li a4, 4
    jal ra, fwrite
    bne a0, a3, exit_54

    # write the rest
    mv a1, s4
    mv a2, s1
    mul a3, s2, s3
    li a4, 4
    jal ra, fwrite
    bne a0, a3, exit_54

    # close file
    mv a1, s4
    jal ra, fclose
    bne a0, x0, exit_55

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

exit_53:
    li a1, 53
    j exit2

exit_54:
    li a1, 54
    j exit2

exit_55:
    li a1, 55
    j exit2