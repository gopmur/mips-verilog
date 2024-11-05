`timescale 1ns/1ps

module MIPS();
    
    reg [31:0] program_counter;
    
    wire [31:0] instruction_bus;
    wire [31:0] data_bus;
    wire [31:0] address_bus;
    
    wire clock_signal;
    
    Clock clock(.clock_signal(clock_signal));
    
    Instruction_memory instruction_memory(
    .address(program_counter),
    .data_out(instruction_bus)
    );
    
    initial begin
        program_counter = 0;
    end
    
    always @(posedge clock_signal) begin
        program_counter = program_counter + 32'd4;
    end
    
endmodule
