`timescale 1ns/1ps

module Clock(clock_signal);
    
    output reg clock_signal;
    
    initial clock_signal = 1'b0;

    always #10 clock_signal = clock_signal ^ 1'b1;
    
    
endmodule
