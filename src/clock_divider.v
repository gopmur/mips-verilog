module ClockDivider #(
    parameter DIVISOR = 2  // Set the divisor value
) (
    input wire clk_in,      // Input clock
    output reg clk_out      // Output divided clock
);

    reg [31:0] counter; // Counter to keep track of clock cycles

    initial begin
      clk_out = 0;
      counter = 0;
    end

    always @(posedge clk_in) begin
        if (counter == (DIVISOR - 1)) begin
            counter <= 0;
            clk_out <= ~clk_out; // Toggle the output clock
        end else begin
            counter <= counter + 1;
        end
    end
endmodule