module Memory #(
    parameter SIZE   = 1024,
    parameter OFFSET = 'h2000
) (
    address,
    data_in,
    read,
    write,
    data_out,
    mode
);

  `include "control_signals.v"

  input [31:0] address;
  input [31:0] data_in;
  input read;
  input write;
  input [1:0] mode;
  output [31:0] data_out;

  reg [7:0] mem_cell[0:(SIZE - 1)];

  wire [31:0] data_out_word =
    read && address[1:0] == 2'b0 ? {
      mem_cell[address + 3 - OFFSET],
      mem_cell[address + 2 - OFFSET],
      mem_cell[address + 1 - OFFSET],
      mem_cell[address - OFFSET]
    } : 32'bz;
  wire [31:0] data_out_half_word =
    read && address[0] == 1'b0 ? {
      16'b0,
      mem_cell[address + 1 - OFFSET],
      mem_cell[address - OFFSET]
    } : 32'bz;
  wire [31:0] data_out_byte = read ? {24'b0, mem_cell[address-OFFSET]} : 32'bz;

  assign data_out =
    mode == MEM_MODE_WORD ? data_out_word :
    mode == MEM_MODE_HALF_WORD ? data_out_half_word :
    mode == MEM_MODE_BYTE ? data_out_byte :
    32'bz;

  always @(*) begin
    if (write) begin
      case (mode)
        MEM_MODE_WORD: begin
          {
          mem_cell[address + 3 - OFFSET],
          mem_cell[address + 2 - OFFSET],
          mem_cell[address + 1 - OFFSET],
          mem_cell[address - OFFSET]
        } = data_in;
        end
        MEM_MODE_HALF_WORD: begin
          {mem_cell[address+1-OFFSET], mem_cell[address-OFFSET]} = data_in;
        end
        MEM_MODE_BYTE: begin
          mem_cell[address-OFFSET] = data_in;
        end
        default: begin
          mem_cell[address-OFFSET] = data_in;
        end
      endcase
    end
  end

endmodule
