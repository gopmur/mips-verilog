main:
	li $a0, 10
	jal func_fib
	j end

func_fib:
	li $at, 1
	beq $a0, $at, return_fib 
	li $at, 2
	beq $a0, $at, return_fib
	
	li $t1, 2
	li $t2, 1
	li $v0, 1
	loop_fib:
		add $t3, $v0, $t2
		move $t2, $v0
		move $v0, $t3
		addi $t1, $t1, 1
		bne $t1, $a0 loop_fib
return_fib:
	jr $ra  
	
end:
	nop
	j end
