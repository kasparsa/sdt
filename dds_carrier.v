`timescale 1ns/10ps

module dds_carrier_8bit (
    input wire clk,
    input wire rst,
    output wire [7:0] sine_out
);

    reg [31:0] phase_acc = 0;
   
    // Use top 8 bits for 256-point LUT
    wire [7:0] addr = phase_acc[31:24];

    // Phase accumulator
    always @(posedge clk) begin
        if (rst)
            phase_acc <= 0;
        else
            phase_acc <= phase_acc + 32'd42949673;   // ~1 MHz @ 100 MHz clock
            //phase_acc <= phase_acc + 32'd50107952; // ~7 MHz @ 600 MHz clock
    end

    // Instantiate the 8-bit sine LUT
    sine_8bit_lut lut (
        .addr (addr),
        .sine_out (sine_out)
    );

endmodule