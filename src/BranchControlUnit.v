module BranchControlUnit (
    opcode,
    zero,
    neg,
    branch_type,
    take_branch
);
  `include "instruction_opcodes.v"

  input [5:0] opcode;
  input zero;
  input neg;
  input [4:0] branch_type;
  output take_branch;

  parameter reg [4:0] BRANCH_LTZ = 5'd0;
  parameter reg [4:0] BRANCH_GEZ = 5'd1;

  assign take_branch =
  opcode == OPCODE_BEQ ? zero :
  opcode == OPCODE_BNE ? ~zero :
  opcode == OPCODE_BGTZ ? ~zero & ~neg :
  opcode == OPCODE_BLEZ ? zero | neg :
  opcode == OPCODE_BZ && branch_type == BRANCH_LTZ ? ~zero & neg :
  opcode == OPCODE_BZ && branch_type == BRANCH_GEZ ? zero | ~neg :
  1'b0;

endmodule
