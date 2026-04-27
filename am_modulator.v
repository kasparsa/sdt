`timescale 1ns/10ps

module am_modulator_8bit (
    input wire clk,
    input wire [7:0] carrier,   // offset binary, 128 = 0
    input wire [7:0] modulator, // offset binary, 128 = 0
    output reg [7:0] am_out
);

    // Convert to signed
    wire signed [8:0] c_signed = {1'b0, carrier} - 9'd128;
    wire signed [8:0] m_signed = {1'b0, modulator} - 9'd128;

    // Multiply (full precision)
    wire signed [17:0] product = c_signed * m_signed;

    // Scale back to ±127 range
    // 127*127 = 16129 → we shift right by 7 bits (÷128)
    wire signed [9:0] modulated = product[17:8];   // >>8

    // Saturation
    wire signed [8:0] sat;
    assign sat = (modulated > 9'sd127)  ? 9'sd127 :
                 (modulated < -9'sd128) ? -9'sd128 :
                 modulated[8:0];

    // Back to offset binary (128 = zero)
    wire [7:0] am_scaled = sat + 8'd128;

    always @(posedge clk) begin
        am_out <= am_scaled;
    end

endmodule