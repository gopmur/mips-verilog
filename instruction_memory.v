module Instruction_memory #(parameter SIZE = 1024)
                           (address,
                            data_out);
    
    input [31:0] address;
    output [31:0] data_out;
    
    reg [7:0] mem_cell [0:(SIZE - 1)];
    
    assign data_out = {mem_cell[address], mem_cell[address + 1], mem_cell[address + 2], mem_cell[address + 3]};
    
    initial begin
      $readmemh("code.mem", mem_cell);
    end
    
endmodule
    
