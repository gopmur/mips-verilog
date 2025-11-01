// WRITE_REGISTER_SRC
parameter WRITE_REGISTER_SRC_LINK_REG = 2'd0;
parameter WRITE_REGISTER_SRC_T_REG = 2'd1;
parameter WRITE_REGISTER_SRC_D_REG = 2'd2;

// PC_SRC
parameter PC_SRC_IMMEDIATE_J = 2'd0;
parameter PC_SRC_REG_OUT_1 = 2'd1;
parameter PC_SRC_IMMEDIATE_I_IF_TAKE_BRANCH = 2'd2;
parameter PC_SRC_NEXT_PC = 2'd3;

parameter REG_WRITE_DATA_SRC_NEXT_PC = 3'd0;
parameter REG_WRITE_DATA_SRC_ALU_OUT = 3'd1;
parameter REG_WRITE_DATA_SRC_LO = 3'd2;
parameter REG_WRITE_DATA_SRC_HI = 3'd3;
parameter REG_WRITE_DATA_SRC_MEMORY_OUT = 3'd4;
parameter REG_WRITE_DATA_SRC_SE_BYTE_MEMORY_OUT = 3'd5;
parameter REG_WRITE_DATA_SRC_SE_HALF_WORD_MEMORY_OUT = 3'd6;

parameter MEM_MODE_WORD = 2'd0;
parameter MEM_MODE_HALF_WORD = 2'd1;
parameter MEM_MODE_BYTE = 2'd2;

parameter ALU_SRC_1_REG_OUT_1 = 1'd0;
parameter ALU_SRC_1_SHIFT_AMOUNT = 1'd1;

parameter ALU_SRC_2_ZERO = 2'd0;
parameter ALU_SRC_2_REG_OUT_2 = 2'd1;
parameter ALU_SRC_2_SE_IMMEDIATE_I = 2'd2;
parameter ALU_SRC_2_SHIFTED_IMMEDIATE_I = 2'd3;
