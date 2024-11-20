// WRITE_REGISTER_SRC
parameter WRITE_REGISTER_SRC_LINK_REG = 2'd0;
parameter WRITE_REGISTER_SRC_T_REG = 2'd1;
parameter WRITE_REGISTER_SRC_D_REG = 2'd2;

// PC_SRC
parameter PC_SRC_IMMEDIATE_J = 2'd0;
parameter PC_SRC_REG_OUT_1 = 2'd1;
parameter PC_SRC_IMMEDIATE_I_IF_TAKE_BRANCH = 2'd2;
parameter PC_SRC_NEXT_PC = 2'd3;

parameter ALU_WRITE_DATA_SRC_NEXT_PC = 2'd0;
parameter ALU_WRITE_DATA_SRC_ALU_OUT = 2'd1;
parameter ALU_WRITE_DATA_SRC_LO = 2'd2;
parameter ALU_WRITE_DATA_SRC_HI = 2'd3;

parameter MEM_MODE_WORD = 2'd0;
parameter MEM_MODE_HALF_WORD = 2'd1;
parameter MEM_MODE_BYTE = 2'd2;
