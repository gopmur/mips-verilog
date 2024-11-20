    li      $2,         10
loop:
    multu   $2,         $2
    mflo    $3
    multu   $3,         $3
		mflo    $3
    multu   $3,         $3
		mflo    $3
    multu   $3,         $3
		mflo    $3
    li      $4,         3
    divu    $2,         $4
    mfhi    $4
    li      $5,         1
    beq     $4,         $5,         label_half_word
    li      $5,         2
    beq     $4,         $5,         label_word
label_byte:
    li      $4,         1
    multu   $4,         $2
    mflo    $4
    sb      $3,         0x2000($4)
    j       label_end
label_half_word:
    li      $4,         2
    multu   $4,         $2
    mflo    $4
    sh      $3,         0x2000($4)
    j       label_end
label_word:
    li      $4,         4
    multu   $4,         $2
    mflo    $4
    sw      $3,         0x2000($4)
    j       label_end
label_end:
    subi    $2,         $2,         1
    bnez    $2,         loop

end:
    nop
    j       end