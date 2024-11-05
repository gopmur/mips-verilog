module Memory_tb; reg [31:0] address; reg [31:0] data_in; reg read; reg write; wire [31:0] data_out; Memory dut (.address(address), .data_in(data_in), .read(read), .write(write), .data_out(data_out));
    
    // Test procedure
    initial begin
        // Initialize signals
        address = 0;
        data_in = 0;
        read    = 0;
        write   = 0;
        
        // Test 1: Write to address 4 and read back
        #10;
        address = 4;
        data_in = 32'hDEADBEEF; // Test data
        write   = 1;
        #10;
        write = 0; // Stop writing
        
        #10;
        read = 1; // Enable read
        #10;
        $display("Test 1: Read from address %d, Data out = %h (Expected: DEADBEEF)", address, data_out);
        read                                             = 0; // Stop reading
        
        // Test 2: Write to address 8 and read back
        #10;
        address = 8;
        data_in = 32'hCAFEBABE; // Another test data
        write   = 1;
        #10;
        write = 0;
        
        #10;
        read = 1;
        #10;
        $display("Test 2: Read from address %d, Data out = %h (Expected: CAFEBABE)", address, data_out);
        read                                             = 0;
        
        // Test 3: Write to address 12 and read back
        #10;
        address = 12;
        data_in = 32'h12345678; // Another test data
        write   = 1;
        #10;
        write = 0;
        
        #10;
        read = 1;
        #10;
        $display("Test 3: Read from address %d, Data out = %h (Expected: 12345678)", address, data_out);
        read                                             = 0;
        
        // Test 4: Attempt to write to address 0 (should not change, as per module design)
        #10;
        address = 0;
        data_in = 32'hFFFFFFFF;
        write   = 1;
        #10;
        write = 0;
        
        // Read from address 0 to confirm no change
        #10;
        read = 1;
        #10;
        $display("Test 4: Read from address %d (should remain 0), Data out = %h (Expected: 00000000)", address, data_out);
        read                                                               = 0;
        
        // Finish simulation
        $finish;
    end
    
endmodule
