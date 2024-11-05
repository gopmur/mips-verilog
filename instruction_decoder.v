module Instruction_decoder(instruction,
                           is_r,
                           is_i,
                           is_j,
                           s_reg,
                           t_reg,
                           d_reg,
                           shift_amount,
                           immediate_i,
                           immediate_j,
                           alu_op);
    
    `include "instruction_opcodes.v"
    `include "function_encodings.v"
    `include "alu_operation_encodings.v"
    
    input [31:0] instruction;
    output is_r;
    output is_i;
    output is_j;
    output [4:0] s_reg;
    output [4:0] t_reg;
    output [4:0] d_reg;
    output [4:0] shift_amount;
    output [15:0] immediate_i;
    output [25:0] immediate_j;
    output [2:0] alu_op;
    
    wire [5:0] opcode;
    wire [5:0] func;
    
    assign opcode       = instruction[31:26];
    assign s_reg        = instruction[25:21];
    assign t_reg        = instruction[20:16];
    assign d_reg        = instruction[15:11];
    assign shift_amount = instruction[10:6];
    assign func         = instruction[5:0];
    assign immediate_i  = instruction[15:0];
    assign immediate_j  = instruction[25:0];
    
    assign is_r = opcode == OPCODE_R_TYPE;
    assign is_i = 
    opcode == OPCODE_BEQ ||
    opcode == OPCODE_BNE ||
    opcode == OPCODE_BLEZ ||
    opcode == OPCODE_BGTZ ||
    opcode == OPCODE_ADDI ||
    opcode == OPCODE_ADDIU ||
    opcode == OPCODE_SLTI ||
    opcode == OPCODE_SLTIU ||
    opcode == OPCODE_ANDI ||
    opcode == OPCODE_ORI ||
    opcode == OPCODE_XORI ||
    opcode == OPCODE_LLO ||
    opcode == OPCODE_LHI ||
    opcode == OPCODE_LB ||
    opcode == OPCODE_LH ||
    opcode == OPCODE_LW ||
    opcode == OPCODE_LBU ||
    opcode == OPCODE_LHU ||
    opcode == OPCODE_SB ||
    opcode == OPCODE_SH ||
    opcode == OPCODE_SW;
    
    assign is_j = opcode == OPCODE_J || opcode == OPCODE_JAL || opcode == OPCODE_TRAP;
    
    assign alu_op = 
    opcode == OPCODE_ADDI || opcode == OPCODE_ADDIU || opcode == OPCODE_R_TYPE && (func == FUNC_ADD || func == FUNC_ADD) ? ALU_OP_ADD :
    opcode == OPCODE_R_TYPE && (func == FUNC_SUB || func == FUNC_SUBU) ? ALU_OP_SUB :
    ALU_OP_ADD;
endmodule
