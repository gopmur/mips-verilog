main:
    # Initialize registers for testing
    addi $t0, $zero, 5      # $t0 = 5
    addi $t1, $zero, -3     # $t1 = -3
    addi $t2, $zero, 0      # $t2 = 0

    # Test arithmetic operations (R-type and I-type)
    add $t3, $t0, $t0       # $t3 = 5 + 5 = 10
    sub $t4, $t0, $t1       # $t4 = 5 - (-3) = 8
    addi $t5, $t1, 4        # $t5 = -3 + 4 = 1
    addi $t6, $t2, -1       # $t6 = 0 - 1 = -1

    # Branch tests
    blez $t1, less_than_or_equal_zero    # Branch if $t1 <= 0
    nop

greater_than_zero:
    add $t7, $zero, $zero    # This line should not execute if blez works correctly

less_than_or_equal_zero:
    bgtz $t0, greater_than_zero   # Branch if $t0 > 0
    nop

equal_test:
    beq $t3, $t4, not_equal     # This branch should not be taken since $t3 != $t4
    nop

    bne $t3, $t4, end           # This branch should be taken since $t3 != $t4

not_equal:
    addi $t8, $zero, 99         # Set $t8 to 99 if bne works correctly

end:
    j end