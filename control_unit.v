module Control_unit(is_r,
                   is_i,
                   is_j,
                   opcode,
                   func,
                   alu_op);
    
    `include "function_encodings.v"
    `include "alu_operation_encodings.v"
    `include "instruction_opcodes.v"

    input is_r;
    input is_i;
    input is_j;
    input [5:0] opcode;
    input [5:0] func;
    
    output [2:0] alu_op;
    
    assign alu_op = 
    opcode == OPCODE_ADDI || opcode == OPCODE_ADDIU || opcode == OPCODE_R_TYPE && (func == FUNC_ADD || func == FUNC_ADD) ? ALU_OP_ADD :
    opcode == OPCODE_R_TYPE && (func == FUNC_SUB || func == FUNC_SUBU) ? ALU_OP_SUB :
    ALU_OP_ADD;
    
endmodule
