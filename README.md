# Fine-Grained DVFS + Intelligent Clock Gating for Ultra-Low-Power RISC-V Cores

## Project Overview
This project aims to implement a low-power RISC-V processor system featuring:
1.  **Intelligent Clock Gating (ICG):** Fine-grained dynamic disabling of clocks to idle sub-modules.
2.  **Fine-Grained DVFS:** Dynamic Voltage and Frequency Scaling controlled by a custom Power Management Unit (PMU).

## Directory Structure
- `rtl/`: SystemVerilog source code.
    - `core/`: The RISC-V processor core (Ibex).
    - `pmu/`: Custom Power Management Unit.
    - `clocking/`: Clock generation and gating logic.
    - `top/`: Top-level system integration.
- `sim/`: Simulation environment (Verilator).
- `sw/`: Software, drivers, and benchmarks.
- `power/`: Power analysis scripts and reports.
- `docs/`: Documentation and specifications.

## Getting Started
(Instructions to be added as the environment is built)
