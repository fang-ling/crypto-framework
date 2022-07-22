.globl classify

.text
classify:
    # =====================================
    # COMMAND LINE ARGUMENTS
    # =====================================
    # Args:
    #   a0 (int)    argc
    #   a1 (char**) argv
    #   a2 (int)    print_classification, if this is zero, 
    #               you should print the classification. Otherwise,
    #               this function should not print ANYTHING.
    # Returns:
    #   a0 (int)    Classification
    # 
    # If there are an incorrect number of command line args,
    # this function returns with exit code 49.
    #
    # Usage:
    #   main.s -m -1 <M0_PATH> <M1_PATH> <INPUT_PATH> <OUTPUT_PATH>
    li t0, 5
    bne a0, t0, exit_49

    # prologue
    addi sp, sp, -48
    sw ra, 0(sp)
    sw s0, 4(sp)
    sw s1, 8(sp)
    sw s2, 12(sp)
    sw s3, 16(sp)
    sw s4, 20(sp)
    sw s5, 24(sp)
    sw s6, 28(sp)
    sw s7, 32(sp)
    sw s8, 36(sp)
    sw s9, 40(sp)
    sw s10, 44(sp)

    # save a0, a1, a2
    mv s0, a1
	# =====================================
    # LOAD MATRICES
    # =====================================
    # Load pretrained m0
    li a0, 4
    call malloc   # malloc 4 bytes
    mv s2, a0
    li a0, 4
    jal ra, malloc   # malloc another 4 bytes
    mv s3, a0

    lw a0, 4(s0)     # m0 file path
    mv a1, s2
    mv a2, s3
    jal ra, read_matrix   
    mv s1, a0


    # Load pretrained m1
    li a0, 4
    jal ra, malloc   # malloc 4 bytes
    mv s5, a0
    li a0, 4
    jal ra, malloc   # malloc another 4 bytes
    mv s6, a0

    lw a0, 8(s0)     # m1 file path
    mv a1, s5
    mv a2, s6
    jal ra, read_matrix   
    mv s4, a0


    # Load input matrix
    li a0, 4
    jal ra, malloc   # malloc 4 bytes
    mv s8, a0
    li a0, 4
    jal ra, malloc   # malloc another 4 bytes
    mv s9, a0

    lw a0, 12(s0)     #  file path
    mv a1, s8
    mv a2, s9
    jal ra, read_matrix   
    mv s7, a0
    
    # dereference
    lw s2, 0(s2)
    lw s3, 0(s3)
    lw s5, 0(s5)
    lw s6, 0(s6)
    lw s8, 0(s8)
    lw s9, 0(s9)
    # =====================================
    # RUN LAYERS
    # =====================================
    # 1. LINEAR LAYER:    m0 * input 34 * 78 = 38
    # 2. NONLINEAR LAYER: ReLU(m0 * input) 
    # 3. LINEAR LAYER:    m1 * ReLU(m0 * input) 56 * 38 = 58
    mv a0, s2
    mul a0, a0, s9
    slli a0, a0, 2
    jal ra, malloc
    mv s10, a0
    mv a0, s1
    mv a1, s2
    mv a2, s3
    mv a3, s7
    mv a4, s8
    mv a5, s9
    mv a6, s10
    jal ra, matmul

    mv s1, s10
    mv s3, s9

    mv a0, s1
    mv a1, s2
    mul a1, a1, s3
    jal ra, relu

    mv a0, s5
    mul a0, a0, s3
    slli a0, a0, 2
    jal ra, malloc 
    mv s10, a0
    mv a0, s4
    mv a1, s5
    mv a2, s6
    mv a3, s1
    mv a4, s2
    mv a5, s3
    mv a6, s10
    jal ra, matmul

    mv s1, s10
    mv s2, s5

    # =====================================
    # WRITE OUTPUT
    # =====================================
    # Write output matrix
    lw a0, 16(s0)
    mv a1, s1
    mv a2, s2
    mv a3, s3
    jal ra, write_matrix
    # =====================================
    # CALCULATE CLASSIFICATION/LABEL
    # =====================================
    # Call argmax
    mv a0, s1
    mv a1, s2
    mul a1, a1, s3
    jal ra, argmax
    # Print classification
    mv a1, a0
    jal ra, print_int
    # Print newline afterwards for clarity
    li a1, '\n'
    jal ra, print_char


    lw ra, 0(sp)
    lw s0, 4(sp)
    lw s1, 8(sp)
    lw s2, 12(sp)
    lw s3, 16(sp)
    lw s4, 20(sp)
    lw s5, 24(sp)
    lw s6, 28(sp)
    lw s7, 32(sp)
    lw s8, 36(sp)
    lw s9, 40(sp)
    lw s10, 44(sp)
    addi sp, sp, 48
    ret

exit_49:
    li a1, 49
    j exit2