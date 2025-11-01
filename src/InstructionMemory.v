module InstructionMemory #(
    parameter SIZE = 32
) (
    address_in,
    data_out
);

  input [31:0] address_in;
  output [31:0] data_out;

  wire [31:0] address = address_in >> 2;

  assign data_out =
  address == 32'd0 ? 32'h0800000f :
  address == 32'd1 ? 32'h24080000 :
  address == 32'd2 ? 32'h24090001 :
  address == 32'd3 ? 32'h00045021 :
  address == 32'd4 ? 32'h19400008 :
  address == 32'd5 ? 32'h20010001 :
  address == 32'd6 ? 32'h102a0006 :
  address == 32'd7 ? 32'h01095820 :
  address == 32'd8 ? 32'h00094021 :
  address == 32'd9 ? 32'h000b4821 :
  address == 32'd10 ? 32'h20010001 :
  address == 32'd11 ? 32'h01415022 :
  address == 32'd12 ? 32'h1d40fffa :
  address == 32'd13 ? 32'h00091021 :
  address == 32'd14 ? 32'h03e00008 :
  address == 32'd15 ? 32'h24040007 :
  address == 32'd16 ? 32'h0c000001 :
  address == 32'd17 ? 32'hac022000 :
  address == 32'd18 ? 32'h00000000 :
  address == 32'd19 ? 32'h08000012 :
  32'h00000000;
endmodule

