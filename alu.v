`timescale 1ns / 1ps
module ALU (
    in1,
    in2,
    op,
    zero,
    neg,
    out,
    out_hi
);

  `include "alu_operation_encodings.v"

  input signed [31:0] in1;
  input signed [31:0] in2;
  input [3:0] op;
  output zero;
  output neg;
  output [31:0] out;
  output [31:0] out_hi;

  wire unsigned [31:0] u_in1 = in1;
  wire unsigned [31:0] u_in2 = in2;

  wire signed [63:0] mult_result;
  wire unsigned [63:0] multu_result;
  wire signed [31:0] div_result;
  wire unsigned [31:0] divu_result;
  wire signed [31:0] mod_result;
  wire unsigned [31:0] modu_result;

  assign mult_result = in1 * in2;
  assign multu_result = u_in1 * u_in2;
  assign div_result = in1 / in2;
  assign divu_result = u_in1 / u_in2;
  assign mod_result = in1 % in2;
  assign modu_result = u_in1 % u_in2;

  assign out =
    op == ALU_OP_ADD ? in1 + in2 :
    op == ALU_OP_SUB ? in1 - in2 :
    op == ALU_OP_MULT ? mult_result[31:0] :
    op == ALU_OP_MULTU ? multu_result[31:0] :
    op == ALU_OP_DIV ? div_result :
    op == ALU_OP_DIVU ? divu_result :
    op == ALU_OP_NOR ? ~(in1 | in2) :
    op == ALU_OP_OR ? in1 | in2 :
    op == ALU_OP_XOR ? in1 ^ in2 :
    op == ALU_OP_AND ? in1 & in2 :
    op == ALU_OP_SLL ? in1 << in2 :
    op == ALU_OP_SRA ? in1 >> in2 :
    op == ALU_OP_SRL ? in1 >>> in2 :
    op == ALU_OP_LT ? in1 < in2 :
    op == ALU_OP_LTU ? u_in1 < u_in2 :
    32'b0;

  assign out_hi =
    op == ALU_OP_MULT ? mult_result[63:32] :
    op == ALU_OP_MULTU ? multu_result[63:32] :
    op == ALU_OP_DIV ? mod_result :
    op == ALU_OP_DIVU ? modu_result :
    32'b0;

  assign zero = out == 32'd0;
  assign neg = out[31] == 1'b1;

endmodule


