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
    
    wire is_r;
    wire is_i;
    wire is_j;
    wire [4:0] s_reg;
    wire [4:0] t_reg;
    wire [4:0] d_reg;
    wire [4:0] shift_amount;
    wire [15:0] immediate_i;
    wire [25:0] immediate_j;
    wire [2:0] alu_op;
    
    Instruction_decoder instruction_decoder(
    .instruction(instruction_bus),
    .is_r(is_r),
    .is_i(is_i),
    .is_j(is_j),
    .s_reg(s_reg),
    .t_reg(t_reg),
    .d_reg(d_reg),
    .shift_amount(shift_amount),
    .immediate_i(immediate_i),
    .immediate_j(immediate_j),
    .alu_op(alu_op)
    );
    
    initial begin
        program_counter = 0;
    end
    
    always @(posedge clock_signal) begin
        program_counter = program_counter + 32'd4;
    end
    
endmodule
