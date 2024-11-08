`timescale 1ns/1ps

module Register_file(read_register1,
                     read_register2,
                     write_register,
                     write_data,
                     reg_write,
                     read_data1,
                     read_data2,
                     clk);
    
    input [4:0] read_register1;
    input [4:0] read_register2;
    input [4:0] write_register;
    input [31:0] write_data;
    input reg_write;
    output [31:0] read_data1;
    output [31:0] read_data2;
    input clk;
    
    reg [31:0] register [0:31];
    
    assign read_data1 = register[read_register1];
    assign read_data2 = register[read_register2];
    
    integer i;
    initial begin
        for (i = 0; i < 32; i = i + 1) begin
            register[i] = 0;
        end
    end
    
    always @(posedge clk) begin
        if (write_register != 0 && reg_write) register[write_register] = write_data;
    end
    
endmodule
    
    // module Register_file_tb;
    
    //   // Testbench signals
    //   reg [4:0] address;
    //   reg [31:0] data_in;
    //   reg read;
    //   reg write;
    //   wire [31:0] data_out;
    
    //   // Instantiate the Register_file module
    //   Register_file uut (
    //     .address(address),
    //     .data_in(data_in),
    //     .read(read),
    //     .write(write),
    //     .data_out(data_out)
    //   );
    
    //   // Test procedure
    //   initial begin
    //     // Test case 1: Write data to address 1
    //     address   = 5'd1;
    //     data_in   = 32'hA5A5A5A5;
    //     read      = 0;
    //     write     = 1;
    //     #10 write = 0; // Toggle write signal
    
    //     // Test case 2: Read data from address 1
    //     #10 read = 1;
    //     #10 read = 0;
    
    //     // Test case 3: Write data to address 2
    //     address   = 5'd2;
    //     data_in   = 32'h5A5A5A5A;
    //     write     = 1;
    //     #10 write = 0;
    
    //     // Test case 4: Read data from address 2
    //     #10 read = 1;
    //     #10 read = 0;
    
    //     // Test case 5: Attempt to write to address 0 (should not change)
    //     address   = 5'd0;
    //     data_in   = 32'hFFFFFFFF;
    //     write     = 1;
    //     #10 write = 0;
    
    //     // Test case 6: Read data from address 0 (should be 0 if protected)
    //     #10 read = 1;
    //     #10 read = 0;
    
    //     // Test case 7: Read an unwritten address (e.g., address 3) - should return 0
    //     address  = 5'd3;
    //     #10 read = 1;
    //     #10 read = 0;
    
    //     // End of simulation
    //     $stop;
    //   end
    
    //   // Monitor changes
    //   initial begin
    //     $monitor("Time = %0t | address = %h | data_in = %h | read = %b | write = %b | data_out = %h",
    //              $time, address, data_in, read, write, data_out);
    //   end
    
    // endmodule
