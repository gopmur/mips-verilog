j main

fibonacci:
    	li   $t0, 0      # First Fibonacci number (Fib(0))
    	li   $t1, 1      # Second Fibonacci number (Fib(1))
    	move $t2, $a0    # Copy input n to $t2

    	blez $t2, fib_end    # If n <= 0, return Fib(0) = 0
    	beq  $t2, 1, fib_end # If n == 1, return Fib(1) = 1

fib_loop:
    	add  $t3, $t0, $t1   # Calculate next Fibonacci number: Fib(n) = Fib(n-1) + Fib(n-2)
    	move $t0, $t1        # Update Fib(n-2) = Fib(n-1)
    	move $t1, $t3        # Update Fib(n-1) = Fib(n)
    	sub  $t2, $t2, 1     # Decrement n
    	bgtz $t2, fib_loop   # Repeat until n > 1

fib_end:
   	move $v0, $t1        # Store result in $v0
    	jr   $ra             # Return to caller

main:
    	li   $a0, 7          # Example input: Calculate Fib(7)
    	jal  fibonacci       # Call the Fibonacci function
    	sw   $v0, 0x2000($zero)

    # Result is now in $v0
    # End program

end: 
	nop
	j end