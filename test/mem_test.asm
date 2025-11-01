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
    lw      $2,         0x2000($0)
    lw      $3,         0x2004($0)
    lh      $4,         0x2006($0)
    lh      $5,         0x2008($0)
    lb      $5,         0x2014($0)
    lb      $6,         0x2015($0)
    lb      $7,         0x2016($0)
    lb      $8,         0x2017($0)
    lh      $9,         0x2014($0)
    lh      $10,        0x2016($0)
    lhu     $11,        0x2014($0)
    lhu     $12,        0x2016($0)
    lbu     $13,        0x2014($0)
    lbu     $14,        0x2015($0)
    lbu     $15,        0x2016($0)
    lbu     $16,        0x2017($0)
end:
    nop
    j       end