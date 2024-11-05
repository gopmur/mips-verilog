module ALU_tb();
    
    reg [31:0] in1;
    reg [31:0] in2;
    reg [2:0] op;
    wire [31:0] out;
    ALU dut (.in1(in1), .in2(in2), .op(op), .out(out));
    
    // ALU operation encodings (from alu_operation_encodings.v)
    parameter ALU_OP_ADD = 3'b000;
    parameter ALU_OP_SUB = 3'b001;
    parameter ALU_OP_MUL = 3'b010;
    parameter ALU_OP_DIV = 3'b011;
    parameter ALU_OP_NOR = 3'b100;
    parameter ALU_OP_OR  = 3'b101;
    parameter ALU_OP_XOR = 3'b110;
    
    // Test procedure
    initial begin
        // Test addition
        in1 = 32'd10; in2 = 32'd5; op = ALU_OP_ADD;
        #10; // Wait for 10 time units
        $display("ADD: %d + %d = %d", in1, in2, out);
        
        // Test subtraction
        in1 = 32'd10; in2 = 32'd5; op = ALU_OP_SUB;
        #10;
        $display("SUB: %d - %d = %d", in1, in2, out);
        
        // Test multiplication
        in1 = 32'd10; in2 = 32'd5; op = ALU_OP_MUL;
        #10;
        $display("MUL: %d * %d = %d", in1, in2, out);
        
        // Test division
        in1 = 32'd10; in2 = 32'd5; op = ALU_OP_DIV;
        #10;
        $display("DIV: %d / %d = %d", in1, in2, out);
        
        // Test NOR
        in1 = 32'b00001111; in2 = 32'b00000001; op = ALU_OP_NOR;
        #10;
        $display("NOR: ~(%b | %b) = %b", in1, in2, out);
        
        // Test OR
        in1 = 32'b00001111; in2 = 32'b00000001; op = ALU_OP_OR;
        #10;
        $display("OR: %b | %b = %b", in1, in2, out);
        
        // Test XOR
        in1 = 32'b00001111; in2 = 32'b00000001; op = ALU_OP_XOR;
        #10;
        $display("XOR: %b ^ %b = %b", in1, in2, out);
        
        // Finish the simulation
        $finish;
    end
    
endmodule
