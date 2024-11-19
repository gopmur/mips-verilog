module Memory #(
    parameter SIZE   = 1024,
    parameter OFFSET = 'h2000
) (
    address,
    data_in,
    read,
    write,
    data_out
);

  input [31:0] address;
  input [31:0] data_in;
  input read;
  input write;
  output [31:0] data_out;

  reg [7:0] mem_cel[0:(SIZE - 1)];

  assign data_out = read && address[1:0] == 2'b0 ? {
    mem_cel[address - OFFSET],
    mem_cel[address + 1 - OFFSET],
    mem_cel[address + 2 - OFFSET],
    mem_cel[address + 3 - OFFSET]
  } : 32'bz;

  always @(posedge write) begin
    {
      mem_cel[address - OFFSET],
      mem_cel[address + 1 - OFFSET],
      mem_cel[address + 2 - OFFSET],
      mem_cel[address + 3 - OFFSET]
    } = data_in;
  end

endmodule
