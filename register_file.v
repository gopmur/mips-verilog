`timescale 1ns / 1ps

module Register_file (
    read_register1,
    read_register2,
    write_register,
    write_data,
    reg_write,
    read_data1,
    read_data2,
    clk
);

  input [4:0] read_register1;
  input [4:0] read_register2;
  input [4:0] write_register;
  input [31:0] write_data;
  input reg_write;
  output [31:0] read_data1;
  output [31:0] read_data2;
  input clk;

  reg [31:0] register[1:31];

  assign read_data1 = read_register1 == 0 ? 32'd0 : register[read_register1];
  assign read_data2 = read_register2 == 0 ? 32'd0 : register[read_register2];

  always @(posedge clk) begin
    if (write_register != 0 && reg_write) register[write_register] = write_data;
  end

endmodule
