li $1, 12
li $2, 23
li $3, -17
li $4, -27
mult $1, $2
mfhi $31
mflo $30
mult $1, $3
mfhi $29
mflo $28
multu $1, $2
mfhi $27
multu $1, $4
div $4, $2
divu $4, $2
end:
	nop
	j end
