module Memory #(parameter SIZE = 1024)
               (address,
                data_in,
                read,
                write,
                data_out);
    
    input [31:0] address;
    input [31:0] data_in;
    input read;
    input write;
    output [31:0] data_out;
    
    reg [7:0] mem_cel [0:(SIZE - 1)];
    
    assign data_out = read ? {mem_cel[address], mem_cel[address + 1], mem_cel[address + 2], mem_cel[address + 3]} : 32'bz;
    
    integer i;
    initial begin
        for (i = 0; i < 1023; i = i + 1) begin
            {mem_cel[address], mem_cel[address + 1], mem_cel[address + 2], mem_cel[address + 3]} = 32'h00000000;
        end
    end
    
    always @(posedge write) begin
        {mem_cel[address], mem_cel[address + 1], mem_cel[address + 2], mem_cel[address + 3]} = data_in;
    end
    
endmodule
