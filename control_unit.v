module Control_unit(is_r,
                    is_i,
                    is_j,
                    opcode,
                    func,
                    alu_op,
                    reg_write);
    
    `include "function_encodings.v"
    `include "alu_operation_encodings.v"
    `include "instruction_opcodes.v"
    
    input is_r;
    input is_i;
    input is_j;
    input [5:0] opcode;
    input [5:0] func;
    
    output [3:0] alu_op;
    output reg_write;
    
    assign reg_write = !(opcode == OPCODE_J);
    
    assign alu_op = 
    opcode == OPCODE_J ? ALU_OP_ADD :
    opcode == OPCODE_JAL ? ALU_OP_ADD :
    opcode == OPCODE_BEQ ? ALU_OP_ADD :
    opcode == OPCODE_BNE ? ALU_OP_ADD :
    opcode == OPCODE_BLEZ ? ALU_OP_ADD :
    opcode == OPCODE_BGTZ ? ALU_OP_ADD :
    opcode == OPCODE_ADDI ? ALU_OP_ADD :
    opcode == OPCODE_ADDIU ? ALU_OP_ADD :
    opcode == OPCODE_SLTI ? ALU_OP_SUB :
    opcode == OPCODE_SLTIU ? ALU_OP_SUB :
    opcode == OPCODE_ANDI ? ALU_OP_AND :
    opcode == OPCODE_ORI ? ALU_OP_OR :
    opcode == OPCODE_XORI ? ALU_OP_XOR :
    opcode == OPCODE_LLO ? ALU_OP_ADD :
    opcode == OPCODE_LHI ? ALU_OP_ADD :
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
    func == FUNC_JAL ? ALU_OP_ADD :
    func == FUNC_MFHI ? ALU_OP_ADD :
    func == FUNC_MTHI ? ALU_OP_ADD :
    func == FUNC_MFLO ? ALU_OP_ADD :
    func == FUNC_MTLO ? ALU_OP_ADD :
    func == FUNC_MULT ? ALU_OP_MUL :
    func == FUNC_MULTU ? ALU_OP_MUL :
    func == FUNC_DIV ? ALU_OP_DIV :
    func == FUNC_DIVU ? ALU_OP_DIV :
    func == FUNC_ADD ? ALU_OP_ADD :
    func == FUNC_ADDU ? ALU_OP_ADD :
    func == FUNC_SUB ? ALU_OP_SUB :
    func == FUNC_SUBU ? ALU_OP_SUB :
    func == FUNC_AND ? ALU_OP_AND :
    func == FUNC_OR ? ALU_OP_OR :
    func == FUNC_XOR ? ALU_OP_XOR :
    func == FUNC_NOR ? ALU_OP_NOR :
    func == FUNC_SLT ? ALU_OP_SUB :
    func == FUNC_SLTU ? ALU_OP_SUB :
    ALU_OP_ADD;
endmodule
