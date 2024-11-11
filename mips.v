`timescale 1ns/1ps

module MIPS();
    
    reg [31:0] program_counter;
    wire [31:0] instruction_bus;
    wire clock_signal;
    
    wire is_r;
    wire is_i;
    wire is_j;
    wire [4:0] s_reg;
    wire [4:0] t_reg;
    wire [4:0] d_reg;
    wire [4:0] shift_amount;
    wire [15:0] immediate_i;
    wire [25:0] immediate_j;
    wire [5:0] func;
    wire [5:0] opcode;
    wire [3:0] alu_op;
    wire reg_write;
    
    wire [31:0] alu_out;
    
    wire [31:0] register_out1;
    wire [31:0] register_out2;
    
    Clock clock(.clock_signal(clock_signal));
    
    Instruction_memory instruction_memory(
    .address(program_counter),
    .data_out(instruction_bus)
    );
    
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
    .func(func),
    .opcode(opcode)
    );
    
    Control_unit control_unit(
    .is_r(is_r),
    .is_i(is_i),
    .is_j(is_j),
    .opcode(opcode),
    .func(func),
    .alu_op(alu_op),
    .reg_write(reg_write)
    );
    
    Register_file register_file(
    .read_register1(s_reg),
    .read_register2(t_reg),
    .write_register(is_i ? t_reg : d_reg),
    .write_data(alu_out),
    .reg_write(reg_write),
    .read_data1(register_out1),
    .read_data2(register_out2),
    .clk(clock_signal)
    );
    
    wire [31:0] immediate_alu_in = {{16{immediate_i[15]}}, immediate_i};
    
    ALU alu(
    .in1(register_out1),
    .in2(is_i ? immediate_alu_in : register_out2),
    .op(alu_op),
    .out(alu_out)
    );
    
    initial begin
        program_counter = 0;
    end
    
    always @(posedge clock_signal) begin
        if (is_j)
            program_counter = {program_counter[31:28], (immediate_j << 2)};
        else
            program_counter = program_counter + 32'd4;
        
    end
    
endmodule
