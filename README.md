# High-Performance 5-bit Carry Look-Ahead Adder (CLA)

![Language](https://img.shields.io/badge/Language-Verilog%20%7C%20SPICE-blue)
![Technology](https://img.shields.io/badge/Technology-TSMC%20180nm%20CMOS-orange)
![Tools](https://img.shields.io/badge/Tools-NGSPICE%20%7C%20MAGIC%20%7C%20Vivado-green)
![Status](https://img.shields.io/badge/Status-Silicon%20Ready-success)

**Course:** VLSI Design (EC5.202) — IIIT Hyderabad  
**Domain:** Mixed-Signal IC Design & FPGA Prototyping

---

## 📖 Executive Summary

This repository documents the end-to-end design and implementation of a **5-bit Carry Look-Ahead (CLA) Adder** targeting the **TSMC 180 nm CMOS process node**. The project bridges the gap between architectural logic design and physical silicon implementation, focusing on critical path optimization and high-speed arithmetic processing.

The design implements a **Full Custom** methodology, proceeding from transistor-level schematic design to manual physical layout, parasitic extraction, and final FPGA validation. A key feature of this implementation is the integration of **True Single Phase Clock (TSPC) dynamic logic** for pipelining, ensuring high throughput with minimized clock loading.

### Key Technical Features
* **Full Custom Layout:** Manual polygon-level design optimized for area efficiency and reduced interconnect capacitance.
* **Dynamic Logic Pipelining:** Utilization of TSPC D Flip-Flops to minimize static power and strictly enforce single-cycle latency.
* **Physical Verification:** Comprehensive analysis including DRC (Design Rule Check), LVS (Layout vs. Schematic), and PEX (Parasitic Extraction).
* **Signal Integrity Analysis:** Rigorous comparison of pre-layout ideal simulations against post-layout extracted netlists to characterize interconnect delays.

## 📂 Directory Manifest

    VLSI/
    ├── Reports/
    │   ├── 2024102015_Report.pdf          # Comprehensive Engineering Report
    │   └── course_project_vlsid2025.pdf   # Submission Documentation
    │
    ├── Verilog/                           # RTL & Functional Verification
    │   ├── top.v                          # Pipelined CLA Top Module
    │   ├── tb_top.v                       # Testbench with Corner Cases
    │   └── run_sim.sh                     # Automation Script
    │
    ├── Magic/                             # Physical Design (Layout)
    │   ├── cla_ff.mag                     # Top-Level Full Custom Layout
    │   ├── cla_ff.ext                     # Parasitic Extraction Database
    │   ├── 5bitpost.cir                   # Post-Layout Netlist (Ready for SPICE)
    │   ├── gates.mag                      # Standard Cell Library (Manual Design)
    │   ├── D_ff.mag                       # TSPC Dynamic Flip-Flop Layout
    │   └── SCN6M_DEEP.09.tech27           # Technology File (TSMC 180nm)
    │
    ├── NGSpice/                           # Analog Simulation
    │   ├── 5bitcla.cir                    # Schematic Netlist
    │   └── TSMC_180nm.txt                 # BSIM3/4 MOSFET Models
    │
    └── FPGA/                              # Hardware Acceleration
        ├── five.v                         # Synthesizable Logic
        └── cla.xdc                        # Physical Constraints (Timing/IO)

## 🏗️ VLSI Architecture

The architecture addresses the propagation delay bottleneck inherent in Ripple Carry Adders (RCA) (O(N) delay) by adopting a parallel prefix computation approach (O(log N) delay). The datapath is segmented into three combinatorial stages and one sequential stage.

### 1. Propagate-Generate (P/G) Pre-computation
Decouples the carry dependency by evaluating local generation and propagation vectors in parallel.
* **Generate (G):** G_i = A_i AND B_i
* **Propagate (P):** P_i = A_i XOR B_i

### 2. Carry Look-Ahead Network (CLN)
The critical path of the design. This block resolves all carry bits (C1...C5) simultaneously using flattened logic equations derived from recursive expansion. This eliminates the "rippling" effect, significantly improving worst-case timing.

### 3. Summation Logic
Final computation stage utilizing the resolved carry vector.
* **Sum (S):** S_i = P_i XOR C_i

### 4. Sequential Pipelining (TSPC)
To facilitate integration into synchronous systems, the design utilizes **True Single Phase Clock (TSPC)** registers.
* **Advantage:** TSPC registers eliminate the need for complementary clock signals, reducing clock skew risks and routing congestion.
* **Latency:** 1 Clock Cycle.

## 🛠️ EDA Toolchain

* **NGSPICE:** Transient and DC analysis for transistor sizing and logical effort calculation.
* **MAGIC VLSI:** Physical layout editor used for polygon-pushing, DRC, and extraction of parasitic capacitors/resistors.
* **Icarus Verilog:** RTL behavioral validation.
* **GTKWave:** Signal timing analysis.
* **Xilinx Vivado:** Logic Synthesis and Place-and-Route (P&R) for FPGA prototyping.

## 🚀 Execution & Verification

### 1. Transistor-Level Simulation (SPICE)
Verify analog behavior and logical correctness under load.

    cd NGSpice
    ngspice 5bitcla.cir       # Schematic Analysis
    ngspice 5bitpost.cir      # Post-Layout verification (Includes Parasitics)

### 2. Physical Layout Inspection
Launch Magic to inspect the physical floorplan, routing channels, and diffusion regions.

    cd Magic
    magic -T SCN6M_DEEP.09.tech27 cla_ff.mag

### 3. Digital Logic Verification
Run the RTL testbench to verify logical equivalence.

    cd Verilog
    chmod +x run_sim.sh
    ./run_sim.sh
    gtkwave dump.vcd

### 4. FPGA Synthesis
1.  Launch **Xilinx Vivado**.
2.  Import `five.v` (Design) and `cla.xdc` (Constraints).
3.  Execute **Synthesis** -> **Implementation** -> **Bitstream Generation**.

## 📊 Performance Characterization

The design was characterized for timing and power using worst-case vectors. A comparison between the ideal schematic and the parasitic-extracted layout reveals the impact of physical interconnects.

### Timing Analysis (Critical Path)

| Metric | Pre-Layout (Schematic) | Post-Layout (Extracted) | Deviation |
| :--- | :--- | :--- | :--- |
| **Propagation Delay** | 2.80 ns | 3.40 ns | +21.4% |
| **Clock-to-Q Delay** | 0.16 ns | 0.22 ns | +37.5% |
| **Max Operating Freq** | ~324 MHz | ~294 MHz | -9.2% |

*The delay increase in post-layout simulation confirms the capture of realistic parasitic capacitance and resistance in the interconnect wiring.*

### Power Dissipation (NGSPICE)

| Metric | Measurement |
| :--- | :--- |
| **Static Power (Leakage)** | 1.81 mW |
| **Dynamic Power (Avg)** | 0.167 mW |
| **Power Delay Product (PDP)** | 325 fJ |

## 👤 Author

**Animish Sharma**
* **Roll No:** 2024102015
* **Institution:** International Institute of Information Technology, Hyderabad (IIIT-H)

## ⚖️ License

This project is open-sourced for academic research and educational evaluation. Commercial usage requires explicit permission.