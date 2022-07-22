# .import ../../src/read_matrix.s
# .import ../../src/utils.s

# .data
# file_path: .asciiz "tests/inputs/test_read_matrix/test_input.bin"

# .text
# main:
#     # Read matrix into memory
#     la s0, file_path
#     addi sp, sp, -8
#     sw s1, 0(sp)
#     sw s2, 4(sp)

#     mv a0, s0
#     mv a1, s1
#     mv a2, s2
#     jal ra, read_matrix


#     # Print out elements of matrix
#     # mv a1, s1
#     # mv a2, s2
#     li a1, 3
#     li a2, 3
#     jal ra, print_int_array

#     # Terminate the program
#     jal exit


.import ../../src/read_matrix.s
.import ../../src/utils.s

.data
file_path: .asciiz "tests/inputs/test_read_matrix/test_input.bin"

.text
main:
    # Read matrix into memory
    addi a0, x0, 4
    call malloc
    add s0, a0, x0                    # rows of matrix

    addi a0, x0, 4
    call malloc
    add s1, a0, x0                    # columns of matrix

    la a0, file_path
    add a1, s0, x0
    add a2, s1, x0
    call read_matrix
    add s5, a0, x0

    # Print out elements of matrix
    lw a1, 0(s0)
    call print_int
    addi a1, x0, ' '
    call print_char
    lw a1, 0(s1)
    call print_int
    addi a1, x0, '\n'
    call print_char

    add s2, x0, x0                    # counter of outer loop
print_outer_loop:
    lw t0, 0(s0)
    bge s2, t0, finish
    lw t0, 0(s1)
    mul t0, s2, t0
    addi t1, x0, 4
    mul s4, t0, t1                    # the address of the first entry in some row
    add s4, s5, s4
    add s3, x0, x0                    # counter of inner loop

print_inner_loop:
    lw t0, 0(s1)
    bge s3, t0, finish_inner_loop
    addi t1, x0, 4
    mul t0, s3, t1
    add t0, s4, t0
    lw a1, 0(t0)
    call print_int
    addi a1, x0, ' '
    call print_char
    addi s3, s3, 1
    j print_inner_loop

finish_inner_loop:
    addi a1, x0, '\n'
    call print_char
    addi s2, s2, 1
    j print_outer_loop

finish:
    # Terminate the program
    addi a0, x0, 10
    ecall