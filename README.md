# Fine-Grained DVFS + Intelligent Clock Gating for Ultra-Low-Power RISC-V Cores

## Project Overview
This project aims to implement a low-power RISC-V processor system featuring:
1.  **Intelligent Clock Gating (ICG):** Fine-grained dynamic disabling of clocks to idle sub-modules.
2.  **Fine-Grained DVFS:** Dynamic Voltage and Frequency Scaling controlled by a custom Power Management Unit (PMU).
3.  **Adaptive FIR Workload Policy:** A streaming FIR accelerator, activity monitor, and automatic DVFS/clock-gating policy that moves between low, nominal, and high performance modes based on workload intensity.

## Directory Structure
- `rtl/`: SystemVerilog source code.
    - `core/`: The RISC-V processor core (Ibex).
    - `pmu/`: Custom Power Management Unit.
    - `clocking/`: Clock generation and gating logic.
    - `accelerator/`: Low-power FIR workload block.
    - `top/`: Top-level system integration.
- `sim/`: Simulation environment (Verilator).
- `sw/`: Software, drivers, and benchmarks.
- `power/`: Power analysis scripts and reports.
- `docs/`: Documentation and specifications.

## Getting Started
There are two bring-up paths:

1.  **Custom low-power block smoke test:** runs today without external dependencies.
2.  **Adaptive DVFS FIR subsystem test:** verifies automatic workload-based DVFS and clock gating.
3.  **Full Ibex wrapper simulation:** intended for a repository checkout that also vendors the lowRISC Ibex RTL under `rtl/core/ibex`.

### Run The Custom Block Smoke Test

Install Icarus Verilog, then run:

```sh
cd sim/smoke
make test
```

Expected output:

```text
tb_power_blocks passed
tb_adaptive_dvfs_fir passed
```

The smoke test also generates a GTKWave-compatible waveform file:

```sh
make waveforms
gtkwave build/tb_power_blocks.vcd
```

Example DVFS/clock-gating waveform:

![DVFS PMU and clock-gating waveform](openroad/results/tb_power_blocks_waveform.png)

Example adaptive FIR/DVFS waveform:

![Adaptive DVFS FIR waveform](openroad/results/tb_adaptive_dvfs_fir_waveform.png)

This verifies:

- PMU memory-mapped writes and readback.
- Voltage regulator transition and stable signaling.
- Clock gating behavior during sleep and wake requests.
- Automatic workload-based policy transitions from low-power idle to high-performance burst mode and back to idle clock gating.

### Full Ibex Simulation

The Verilator flow in `sim/verilator` expects the Ibex source tree at:

```text
rtl/core/ibex
```

After adding that dependency and building `sw/simple_test.bin`, run:

```sh
cd sim/verilator
make run
```

## Memory Map

The PMU is mapped at `0x8000_0000`.

| Offset | Register | Access | Description |
| --- | --- | --- | --- |
| `0x00` | FE control | RW | Front-end voltage/frequency performance level. |
| `0x04` | EX control | RW | Execute-stage voltage/frequency performance level. |
| `0x08` | LSU control | RW | Load-store voltage/frequency performance level. |

Performance levels use `2'b00` for low, `2'b01` for nominal, and `2'b10` for high.

## Current Status

The custom PMU, regulator, ICG, CDC FIFO, adaptive workload monitor, and FIR workload blocks are self-contained RTL. `adaptive_dvfs_fir_top` is the upgraded integrated demonstration target and has completed simulation plus OpenROAD RTL-to-GDS. `rtl/top/ibex_top_wrapper.sv` documents the intended Ibex integration and requires the external Ibex dependency for full-system simulation.

## OpenROAD Flow

OpenROAD is used for ASIC-style synthesis, placement, routing, timing, area, and power reports. It is not a replacement for RTL functional simulation.

OpenROAD-flow-scripts configurations are provided under `openroad/` for `dvfs_demo_top` and the upgraded `adaptive_dvfs_fir_top`, both of which avoid the external Ibex dependency and focus on project-owned low-power RTL. See `openroad/README.md` for the Sky130 command line.

Final report: [`docs/rtl_to_gds_final_report.pdf`](docs/rtl_to_gds_final_report.pdf)

Adaptive upgrade report: [`docs/adaptive_dvfs_fir_final_report.pdf`](docs/adaptive_dvfs_fir_final_report.pdf)

Upgraded adaptive target summary: [`openroad/results/adaptive_dvfs_fir_top/summary.md`](openroad/results/adaptive_dvfs_fir_top/summary.md)

Final Sky130HD GDS layout screenshot:

![DVFS demo top GDS layout](openroad/results/dvfs_demo_top_gds.png)
