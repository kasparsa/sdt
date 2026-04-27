# Software Defined Transmitter (SDT)

A frequency-sweeping Software Defined Transmitter implemented on a Cyclone V FPGA using Verilog HDL.

The transmitter generates a continuous frequency sweep from **60 Hz to 14 kHz** within **one second**, with a **1 MHz carrier** modulated by the sweep signal.

---

## 🎯 Project Overview

This project demonstrates a complete **Software Defined Transmitter** where most signal generation and modulation is performed mathematically inside the FPGA, rather than using discrete analog components.

An analog prototype PCB was built for comparison to highlight the advantages of the digital/software approach: precision, flexibility, and repeatability.

---

## 🛠 Features

- Frequency sweep: **60 Hz → 14 kHz** in 1 second
- Carrier frequency: **1 MHz**
- Direct Digital Synthesis (DDS) for both carrier and modulation signals
- 10-bit sine LUT for high-quality waveform generation
- Simple 8-bit resistor-ladder DAC using FPGA output pins
- Fully synthesizable Verilog HDL design
- PLL-based clock generation from 50 MHz input

---

## 📁 Project Files

| File                    | Description                                      |
|-------------------------|--------------------------------------------------|
| `am_modulator.v`        | Amplitude modulator combining carrier and modulation |
| `DDS7MHz.v`             | Top-level DDS module (7 MHz variant)            |
| `dds_carrier.v`         | DDS generator for the 1 MHz carrier             |
| `dds_modulator.v`       | DDS generator for the 60 Hz–14 kHz sweep        |
| `pll_50_to_200.v`       | PLL module (50 MHz → 200 MHz)                   |
| `sine_lut_10bit.v`      | 10-bit sine wave lookup table                   |

---

## 🧩 How It Works

1. A **PLL** multiplies the 50 MHz input clock to 200 MHz for high-resolution timing.
2. Two independent **DDS** cores generate:
   - A clean 1 MHz carrier signal
   - A low-frequency modulation signal sweeping from 60 Hz to 14 kHz
3. The **AM modulator** multiplies the carrier by the modulation signal.
4. The resulting digital waveform is output through **8 FPGA pins** connected to a simple **resistor-ladder DAC**, producing the final analog RF signal.

---

## Purpose

This project serves as a practical demonstration that complex analog signal generation and modulation can be replaced by pure digital logic and mathematics inside an FPGA — offering better performance, easier tuning, and full software control.

---

## Future Improvements

- Higher resolution DAC interface
- Different modulation schemes (FM, PM, etc.)
- Real-time frequency control via UART or buttons
- Integration with SDR receive chain

---

**Feel free to explore the code and adapt it for your own projects!**

Any feedback, suggestions, or improvements are highly welcome.

<video src="https://github.com/kasparsa/sdt/tree/main/doc/20260427_224420.mp4"
       controls
       width="100%"
       autoplay
       loop
       muted>
</video>
