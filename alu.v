`timescale 1ns/1ps
module ALU(in1,
           in2,
           op,
           zero,
           neg,
           out);
    
    `include "alu_operation_encodings.v"
    input [31:0] in1;
    input [31:0] in2;
    input [2:0] op;
    output zero;
    output neg;
    output [31:0] out;
    
    assign out = 
    op == ALU_OP_ADD ? in1 + in2 :
    op == ALU_OP_SUB ? in1 - in2 :
    op == ALU_OP_MUL ? in1 * in2 :
    op == ALU_OP_DIV ? in1 / in2 :
    op == ALU_OP_NOR ? ~(in1 | in2) :
    op == ALU_OP_OR ? in1 | in2 :
    op == ALU_OP_XOR ? in1 ^ in2 :
    op == ALU_OP_AND ? in1 & in2 :
    op == ALU_OP_SLL ? in1 << in2 :
    op == ALU_OP_SRA ? in1 >> in2 :
    op == ALU_OP_SRL ? in1 >>> in2 :
    32'bz;

    assign zero = out == 32'd0;
    assign neg = out[31] == 1'b1;
    
endmodule
    
    
