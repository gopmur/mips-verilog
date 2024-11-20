module Control_unit (
    is_nop,
    is_r,
    is_i,
    is_j,
    opcode,
    func,
    alu_op,
    is_branch,
    is_branch_z,
    is_jr,
    write_register_src,
    pc_src,
    reg_write,
    reg_write_data_src,
    special_reg_write,
    mem_write,
    mem_read,
    mem_mode,
    alu_src_1,
    alu_src_2
);

  `include "function_encodings.v"
  `include "alu_operation_encodings.v"
  `include "instruction_opcodes.v"
  `include "control_signals.v"

  input is_nop;
  input is_r;
  input is_i;
  input is_j;
  input [5:0] opcode;
  input [5:0] func;

  output [3:0] alu_op;
  output reg_write;
  output special_reg_write;
  output is_branch;
  output is_branch_z;
  output is_jr;
  output [1:0] write_register_src;
  output [1:0] pc_src;
  output [2:0] reg_write_data_src;
  output mem_read;
  output mem_write;
  output [1:0] mem_mode;
  output alu_src_1;
  output [1:0] alu_src_2;

  assign mem_mode =
    opcode == OPCODE_LW || opcode == OPCODE_SW ? MEM_MODE_WORD :
    opcode == OPCODE_LH || opcode == OPCODE_LHU || opcode == OPCODE_SH ? MEM_MODE_HALF_WORD :
    opcode == OPCODE_LB || opcode == OPCODE_LBU || opcode == OPCODE_SB ? MEM_MODE_BYTE :
    MEM_MODE_BYTE;

  assign mem_read =
    opcode == OPCODE_LB ||
    opcode == OPCODE_LBU ||
    opcode == OPCODE_LH ||
    opcode == OPCODE_LHU ||
    opcode == OPCODE_LW;

  assign alu_src_1 =
    opcode == OPCODE_R_TYPE && (
      func == FUNC_SLL ||
      func == FUNC_SRL ||
      func == FUNC_SRA
    ) ? ALU_SRC_1_SHIFT_AMOUNT : ALU_SRC_1_REG_OUT_1;

  assign alu_src_2 =
    is_branch_z ? ALU_SRC_2_ZERO :
    is_branch ? ALU_SRC_2_REG_OUT_2 :
    opcode == OPCODE_LUI ? ALU_SRC_2_SHIFTED_IMMEDIATE_I :
    is_i ? ALU_SRC_2_SE_IMMEDIATE_I :
    ALU_SRC_2_REG_OUT_2;

  assign mem_write = opcode == OPCODE_SB || opcode == OPCODE_SH || opcode == OPCODE_SW;

  assign is_branch = opcode == OPCODE_BEQ || opcode == OPCODE_BNE;
  assign is_branch_z = opcode == OPCODE_BGTZ || opcode == OPCODE_BLEZ || opcode == OPCODE_BZ;
  assign is_jr = opcode == OPCODE_R_TYPE && (func == FUNC_JR || func == FUNC_JALR);

  assign pc_src =
    is_j ? PC_SRC_IMMEDIATE_J :
    is_jr ? PC_SRC_REG_OUT_1 :
    is_branch || is_branch_z ? PC_SRC_IMMEDIATE_I_IF_TAKE_BRANCH :
    PC_SRC_NEXT_PC;

  assign write_register_src =
    opcode == OPCODE_JAL || (opcode == OPCODE_R_TYPE && func == FUNC_JALR) ? WRITE_REGISTER_SRC_LINK_REG :
    is_i ? WRITE_REGISTER_SRC_T_REG :
    WRITE_REGISTER_SRC_D_REG;

  // disable resgister write if
  assign reg_write =
  !(
    is_nop ||
    opcode == OPCODE_J ||
    opcode == OPCODE_BEQ ||
    opcode == OPCODE_BNE ||
    opcode == OPCODE_BGTZ ||
    opcode == OPCODE_BLEZ ||
    opcode == OPCODE_BZ ||
    opcode == OPCODE_SW ||
    opcode == OPCODE_SB ||
    opcode == OPCODE_SH ||
    opcode == OPCODE_R_TYPE && (
      func == FUNC_JR ||
      func == FUNC_MULT ||
      func == FUNC_MULTU ||
      func == FUNC_DIV ||
      func == FUNC_DIVU
    )
  );

  assign special_reg_write =
  opcode == OPCODE_R_TYPE && (
    func == FUNC_MULT ||
    func == FUNC_MULTU ||
    func == FUNC_DIV ||
    func == FUNC_DIVU
  );

  assign reg_write_data_src =
    opcode == OPCODE_JAL || (opcode == OPCODE_R_TYPE && func == FUNC_JALR) ? REG_WRITE_DATA_SRC_NEXT_PC :
    opcode == OPCODE_R_TYPE && func == FUNC_MFHI ? REG_WRITE_DATA_SRC_HI :
    opcode == OPCODE_R_TYPE && func == FUNC_MFLO ? REG_WRITE_DATA_SRC_LO :
    opcode == OPCODE_LW || opcode == OPCODE_LHU || opcode == OPCODE_LBU ? REG_WRITE_DATA_SRC_MEMORY_OUT :
    opcode == OPCODE_LH ? REG_WRITE_DATA_SRC_SE_HALF_WORD_MEMORY_OUT :
    opcode == OPCODE_LB ? REG_WRITE_DATA_SRC_SE_BYTE_MEMORY_OUT :
    REG_WRITE_DATA_SRC_ALU_OUT;

  assign alu_op =
    opcode == OPCODE_J ? ALU_OP_ADD :
    opcode == OPCODE_JAL ? ALU_OP_ADD :
    opcode == OPCODE_BEQ ? ALU_OP_SUB :
    opcode == OPCODE_BNE ? ALU_OP_SUB :
    opcode == OPCODE_BZ ? ALU_OP_ADD :
    opcode == OPCODE_BLEZ ? ALU_OP_ADD :
    opcode == OPCODE_BGTZ ? ALU_OP_ADD :
    opcode == OPCODE_ADDI ? ALU_OP_ADD :
    opcode == OPCODE_ADDIU ? ALU_OP_ADD :
    opcode == OPCODE_SLTI ? ALU_OP_LT :
    opcode == OPCODE_SLTIU ? ALU_OP_LTU :
    opcode == OPCODE_ANDI ? ALU_OP_AND :
    opcode == OPCODE_ORI ? ALU_OP_OR :
    opcode == OPCODE_XORI ? ALU_OP_XOR :
    opcode == OPCODE_LUI ? ALU_OP_ADD :
    opcode == OPCODE_TRAP ? ALU_OP_ADD :
    opcode == OPCODE_LB ? ALU_OP_ADD :
    opcode == OPCODE_LH ? ALU_OP_ADD :
    opcode == OPCODE_LW ? ALU_OP_ADD :
    opcode == OPCODE_LBU ? ALU_OP_ADD :
    opcode == OPCODE_LHU ? ALU_OP_ADD :
    opcode == OPCODE_SB ? ALU_OP_ADD :
    opcode == OPCODE_SH ? ALU_OP_ADD :
    opcode == OPCODE_SW ? ALU_OP_ADD :
    func == FUNC_SLL ? ALU_OP_SLL :
    func == FUNC_SRL ? ALU_OP_SRL :
    func == FUNC_SRA ? ALU_OP_SRA :
    func == FUNC_SLLV ? ALU_OP_SLL :
    func == FUNC_SRLV ? ALU_OP_SRL :
    func == FUNC_SRAV ? ALU_OP_SRA :
    func == FUNC_JR ? ALU_OP_ADD :
    func == FUNC_JALR ? ALU_OP_ADD :
    func == FUNC_MFHI ? ALU_OP_ADD :
    func == FUNC_MTHI ? ALU_OP_ADD :
    func == FUNC_MFLO ? ALU_OP_ADD :
    func == FUNC_MTLO ? ALU_OP_ADD :
    func == FUNC_MULT ? ALU_OP_MULT :
    func == FUNC_MULTU ? ALU_OP_MULTU :
    func == FUNC_DIV ? ALU_OP_DIV :
    func == FUNC_DIVU ? ALU_OP_DIVU :
    func == FUNC_ADD ? ALU_OP_ADD :
    func == FUNC_ADDU ? ALU_OP_ADD :
    func == FUNC_SUB ? ALU_OP_SUB :
    func == FUNC_SUBU ? ALU_OP_SUB :
    func == FUNC_AND ? ALU_OP_AND :
    func == FUNC_OR ? ALU_OP_OR :
    func == FUNC_XOR ? ALU_OP_XOR :
    func == FUNC_NOR ? ALU_OP_NOR :
    func == FUNC_SLT ? ALU_OP_LT :
    func == FUNC_SLTU ? ALU_OP_LTU :
    ALU_OP_ADD;
endmodule
