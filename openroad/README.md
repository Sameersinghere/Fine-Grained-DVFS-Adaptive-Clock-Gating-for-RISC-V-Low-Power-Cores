# OpenROAD Physical Design Flow

This directory contains out-of-tree OpenROAD-flow-scripts setups for the custom DVFS/clock-gating blocks.

The full `ibex_top_wrapper` depends on an external Ibex checkout, so the OpenROAD target here uses `dvfs_demo_top`, which exercises the project-owned PMU, voltage regulator, and clock-gating RTL without requiring the full core dependency.

The upgraded target is `adaptive_dvfs_fir_top`, which integrates a streaming FIR workload, activity monitor, automatic DVFS policy, voltage regulation, and clock gating.

## Prerequisites

Install OpenROAD-flow-scripts with the Sky130 platform enabled. The easiest route is the official Docker image:

```sh
docker pull openroad/orfs:latest
```

## Run With A Local OpenROAD-flow-scripts Checkout

From the `flow` directory of OpenROAD-flow-scripts:

```sh
make DESIGN_CONFIG=/absolute/path/to/Fine-Grained-DVFS-Adaptive-Clock-Gating-for-RISC-V-Low-Power-Cores/openroad/sky130hd/dvfs_demo_top/config.mk \
  OPENROAD_EXE=/path/to/openroad \
  YOSYS_EXE=/path/to/yosys \
  PYTHON_EXE=/path/to/python3 final
```

For the upgraded adaptive target:

```sh
make DESIGN_CONFIG=/absolute/path/to/Fine-Grained-DVFS-Adaptive-Clock-Gating-for-RISC-V-Low-Power-Cores/openroad/sky130hd/adaptive_dvfs_fir_top/config.mk \
  OPENROAD_EXE=/path/to/openroad \
  YOSYS_EXE=/path/to/yosys \
  PYTHON_EXE=/path/to/python3 final
```

The design uses:

- Platform: `sky130hd`
- Top modules: `dvfs_demo_top`, `adaptive_dvfs_fir_top`
- Clock: `clk_i`
- Target period: 20 ns

## Local Sky130 Run Summary

The `dvfs_demo_top` design was run through OpenROAD-flow-scripts on Sky130HD through detailed routing and final OpenROAD reporting.

The committed result summary, report snapshots, and final GDS screenshot are under `openroad/results/`.

The upgraded `adaptive_dvfs_fir_top` result summary is under `openroad/results/adaptive_dvfs_fir_top/`.

| Metric | Result |
| --- | ---: |
| Synthesized area | 2744 um^2 |
| Final design area | 3193 um^2 |
| Final utilization | 36% |
| Minimum clock period | 7.40 ns |
| Estimated Fmax | 135.16 MHz |
| Worst negative slack | 0.00 ns |
| Total negative slack | 0.00 ns |
| Setup violations | 0 |
| Hold violations | 0 |
| Detailed-route violations | 0 |
| Antenna violations | 0 |
| Estimated total power | 0.55 mW |
| Worst VDD IR drop | 0.092 mV |

Generated artifacts included final ODB, DEF, SPEF, SDC, gate-level Verilog, and merged GDS. GDS merge was verified with KLayout 0.30.12 with matching LEF/GDS cells and no orphan cells.

## Functional Smoke Test

OpenROAD reports physical-design metrics. Use the existing smoke test for RTL behavior:

```sh
cd sim/smoke
make test
```
