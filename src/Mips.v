`timescale 1ns / 1ps

module Mips;

  `include "ControlSignals.v"

  reg [31:0] program_counter;
  wire [31:0] instruction_bus;
  wire clock_signal;

  wire [4:0] s_reg;
  wire [4:0] t_reg;
  wire [4:0] d_reg;
  wire [4:0] shift_amount;
  wire [15:0] immediate_i;
  wire [25:0] immediate_j;
  wire [5:0] func;
  wire [5:0] opcode;
  wire [3:0] alu_op;

  wire [31:0] alu_out;
  wire [31:0] alu_out_hi;
  wire alu_zero;
  wire alu_neg;
  wire take_branch;

  // control signals
  wire is_r;
  wire is_i;
  wire is_j;
  wire is_nop;
  wire is_branch;
  wire is_branch_z;
  wire is_jr;
  wire reg_write;
  wire special_reg_write;
  wire [1:0] write_register_src;
  wire [2:0] reg_write_data_src;
  wire [1:0] pc_src;
  wire mem_write;
  wire mem_read;
  wire [1:0] mem_mode;
  wire alu_src_1;
  wire [1:0] alu_src_2;

  wire [31:0] register_out1;
  wire [31:0] register_out2;
  wire [31:0] next_pc = program_counter + 32'd4;

  wire [31:0] memory_out;

  assign is_nop = instruction_bus == 32'b0;

  // special registers
  reg [31:0] reg_lo;
  reg [31:0] reg_hi;

  wire clock_signal_raw;

  Clock clock (.clock_signal(clock_signal_raw));
  ClockDivider clock_divider (
      .clk_in (clock_signal_raw),
      .clk_out(clock_signal)
  );

  InstructionMemory instruction_memory (
      .address_in(program_counter),
      .data_out  (instruction_bus)
  );

  InstructionDecoder instruction_decoder (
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

  ControlUnit control_unit (
      .is_nop(is_nop),
      .is_r(is_r),
      .is_i(is_i),
      .is_j(is_j),
      .opcode(opcode),
      .func(func),
      .alu_op(alu_op),
      .reg_write(reg_write),
      .special_reg_write(special_reg_write),
      .is_branch(is_branch),
      .is_branch_z(is_branch_z),
      .write_register_src(write_register_src),
      .reg_write_data_src(reg_write_data_src),
      .pc_src(pc_src),
      .mem_write(mem_write),
      .mem_read(mem_read),
      .mem_mode(mem_mode),
      .alu_src_1(alu_src_1),
      .alu_src_2(alu_src_2)
  );

  wire [5:0] reg_write_register_in =
    write_register_src == WRITE_REGISTER_SRC_LINK_REG ? 5'd31 :
    write_register_src == WRITE_REGISTER_SRC_T_REG ? t_reg :
    write_register_src == WRITE_REGISTER_SRC_D_REG ? d_reg :
    0;

  wire [31:0] memory_out_half_word = {{16{memory_out[15]}}, memory_out[15:0]};
  wire [31:0] memory_out_byte = {{24{memory_out[7]}}, memory_out[7:0]};

  wire [31:0] reg_write_data_in =
    reg_write_data_src == REG_WRITE_DATA_SRC_HI ? reg_hi :
    reg_write_data_src == REG_WRITE_DATA_SRC_LO ? reg_lo :
    reg_write_data_src == REG_WRITE_DATA_SRC_NEXT_PC ? next_pc :
    reg_write_data_src == REG_WRITE_DATA_SRC_ALU_OUT ? alu_out :
    reg_write_data_src == REG_WRITE_DATA_SRC_MEMORY_OUT ? memory_out :
    reg_write_data_src == REG_WRITE_DATA_SRC_SE_BYTE_MEMORY_OUT ? memory_out_byte :
    reg_write_data_src == REG_WRITE_DATA_SRC_SE_HALF_WORD_MEMORY_OUT ? memory_out_half_word :
    alu_out;

  RegisterFile register_file (
      .read_register1(s_reg),
      .read_register2(t_reg),
      .write_register(reg_write_register_in),
      .write_data(reg_write_data_in),
      .reg_write(reg_write),
      .read_data1(register_out1),
      .read_data2(register_out2),
      .clk(clock_signal)
  );

  wire [31:0] sign_extended_immediate_i = {{16{immediate_i[15]}}, immediate_i};
  wire [31:0] shifted_immediate_i = immediate_i << 16;

  wire [31:0] alu_in2 =
    alu_src_2 == ALU_SRC_2_SE_IMMEDIATE_I ? sign_extended_immediate_i :
    alu_src_2 == ALU_SRC_2_SHIFTED_IMMEDIATE_I ? shifted_immediate_i :
    alu_src_2 == ALU_SRC_2_ZERO ? 32'd0 :
    alu_src_2 == ALU_SRC_2_REG_OUT_2 ? register_out2 :
    register_out2;

  wire [31:0] alu_in1 =
    alu_src_1 == ALU_SRC_1_REG_OUT_1 ? register_out1 :
    alu_src_1 == ALU_SRC_1_SHIFT_AMOUNT ? shift_amount :
    register_out1;

  Alu alu (
      .in1(alu_in1),
      .in2(alu_in2),
      .op(alu_op),
      .out(alu_out),
      .out_hi(alu_out_hi),
      .zero(alu_zero),
      .neg(alu_neg)
  );

  BranchControlUnit branch_control_unit (
      .opcode(opcode),
      .zero(alu_zero),
      .neg(alu_neg),
      .branch_type(t_reg),
      .take_branch(take_branch)
  );

  Memory memory (
      .address(alu_out),
      .data_in(register_out2),
      .read(mem_read),
      .write(mem_write),
      .data_out(memory_out),
      .mode(mem_mode)
  );

  initial begin
    program_counter = 0;
  end

  always @(posedge clock_signal) begin
    if (special_reg_write) begin
      reg_lo = alu_out;
      reg_hi = alu_out_hi;
    end

    case (pc_src)
      PC_SRC_IMMEDIATE_J: program_counter = {next_pc[31:28], (immediate_j << 2)};
      PC_SRC_IMMEDIATE_I_IF_TAKE_BRANCH: begin
        if (take_branch) program_counter = next_pc + (sign_extended_immediate_i << 2);
        else program_counter = next_pc;
      end
      PC_SRC_REG_OUT_1: program_counter = register_out1;
      PC_SRC_NEXT_PC: program_counter = next_pc;
      default: program_counter = next_pc;
    endcase
  end

endmodule
