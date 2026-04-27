`timescale 1ns/10ps

module dds_modulator_8bit (
    input wire clk,
    input wire rst,
    output wire [7:0] sine_out
);

    // =============================================
    // Frequency constants (100 MHz clock)
    // =============================================
    localparam [31:0] INC_60HZ  = 32'd2576;   // ~60 Hz
    localparam [31:0] INC_14KHZ = 32'd601295; // ~14 kHz

    reg [31:0] phase_acc = 0;
    reg [31:0] freq_inc  = INC_60HZ;

    // Sweep accumulator
    reg [31:0] sweep_cnt = 0;

    // Update frequency every 4096 clocks (~24 kHz update rate) for smoothness
    wire update_freq = (sweep_cnt[11:0] == 12'd0);

    // Use top 8 bits for 256-point LUT
    wire [7:0] addr = phase_acc[31:24];

    always @(posedge clk) begin
        if (rst) begin
            phase_acc <= 0;
            freq_inc  <= INC_60HZ;
            sweep_cnt <= 0;
        end
        else begin
            // ============== Frequency Sweep ==============
            sweep_cnt <= sweep_cnt + 1;

            if (sweep_cnt == 32'd99_999_999) begin   // 1 second @ 100 MHz
                sweep_cnt <= 0;
                freq_inc  <= INC_60HZ;               // restart sweep
            end
            else if (update_freq) begin
                // Linear ramp from 60 Hz to 14 kHz
                freq_inc <= freq_inc + 32'd6;        // ≈ 598719 / 100000000 * 4096
            end

            // ============== Normal DDS Phase Accumulator ==============
            phase_acc <= phase_acc + freq_inc;
        end
    end

    // Instantiate the LUT
    sine_8bit_lut lut (
        .addr     (addr),
        .sine_out (sine_out)
    );

endmodule