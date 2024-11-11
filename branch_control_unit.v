module Branch_control_unit(opcode, zero, neg, take_branch);
  `include "instruction_opcodes.v"
  
  input [5:0] opcode;
  input zero;
  input neg;
  output take_branch;

  assign take_branch = 
  opcode == OPCODE_BEQ ? zero :
  opcode == OPCODE_BNE ? ~zero :
  opcode == OPCODE_BGTZ ? ~zero & ~neg :
  opcode == OPCODE_BLEZ ? zero | neg :
  1'b0;

endmodule
