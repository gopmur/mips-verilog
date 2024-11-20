.data
result: .word   0                   # Space for storing results

.text
        .globl  main

main:
    # Test sll (Shift Left Logical)
    li      $t0,    0x00000001      # Load immediate 1 into $t0
    sll     $t1,    $t0,        2   # Shift left logical $t0 by 2 bits, store result in $t1
    sw      $t1,    result          # Store result in memory

    # Test sllv (Shift Left Logical Variable)
    li      $t0,    0x00000001      # Load immediate 1 into $t0
    li      $t2,    3               # Load immediate 3 into $t2
    sllv    $t3,    $t0,        $t2 # Shift left logical $t0 by the number in $t2, store in $t3
    sw      $t3,    result          # Store result in memory

    # Test srl (Shift Right Logical)
    li      $t0,    0x00000010      # Load immediate 16 into $t0
    srl     $t1,    $t0,        2   # Shift right logical $t0 by 2 bits, store result in $t1
    sw      $t1,    result          # Store result in memory

    # Test srlv (Shift Right Logical Variable)
    li      $t0,    0x00000010      # Load immediate 16 into $t0
    li      $t2,    3               # Load immediate 3 into $t2
    srlv    $t3,    $t0,        $t2 # Shift right logical $t0 by the number in $t2, store in $t3
    sw      $t3,    result          # Store result in memory

    # Test sra (Shift Right Arithmetic)
    li      $t0,    0x80000000      # Load immediate for negative number (-2147483648)
    sra     $t1,    $t0,        2   # Shift right arithmetic $t0 by 2 bits, store result in $t1
    sw      $t1,    result          # Store result in memory

    # Test srav (Shift Right Arithmetic Variable)
    li      $t0,    0x80000000      # Load immediate for negative number (-2147483648)
    li      $t2,    3               # Load immediate 3 into $t2
    srav    $t3,    $t0,        $t2 # Shift right arithmetic $t0 by the number in $t2, store in $t3
    sw      $t3,    result          # Store result in memory

    # Exit program
end:
  nop
  j end