`timescale 1ns/10ps

module DDS7MHz (
    input  wire        CLOCK_50,
    input  wire        rst_n,       // Active-low reset
    output wire [7:0]  DAC_OUT
);

    wire clk_100;
    wire pll_locked;
    wire rst = ~rst_n | ~pll_locked;

    // === PLL Instantiation ===
    // NOTE: You wrote pll_50_to_200 but output is clk_100 → make sure your PLL really outputs 100 MHz
    pll_50_to_200 u_pll (
        .refclk   (CLOCK_50),
        .rst      (~rst_n),
        .outclk_0 (clk_100),
        .locked   (pll_locked)
    );

    wire [7:0] carrier;
    wire [7:0] modulator;     // Commented out
    wire [7:0] am_signal;     // Commented out

    // === Carrier DDS (7 MHz) ===
    dds_carrier_8bit u_carrier (
        .clk      (clk_100),
        .rst      (rst),
        .sine_out (carrier)
    );

    // === Modulation section commented out for pure sine wave ===
    
    dds_modulator_8bit u_modulator (
        .clk      (clk_100),
        .rst      (rst),
        .sine_out (modulator)
    );

    am_modulator_8bit u_am (
        .clk       (clk_100),
        .carrier   (carrier),
        .modulator (modulator),
        .am_out    (am_signal)
    );

    // Output pure carrier sine wave
    assign DAC_OUT = am_signal;

endmodule