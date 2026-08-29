# OpenROAD Physical Design Flow

This directory contains an out-of-tree OpenROAD-flow-scripts setup for the custom DVFS/clock-gating blocks.

The full `ibex_top_wrapper` depends on an external Ibex checkout, so the OpenROAD target here uses `dvfs_demo_top`, which exercises the project-owned PMU, voltage regulator, and clock-gating RTL without requiring the full core dependency.

## Prerequisites

Install OpenROAD-flow-scripts with the Sky130 platform enabled. The easiest route is the official Docker image:

```sh
docker pull openroad/orfs:latest
```

## Run With A Local OpenROAD-flow-scripts Checkout

From the `flow` directory of OpenROAD-flow-scripts:

```sh
make DESIGN_CONFIG=/absolute/path/to/Fine-Grained-DVFS-Adaptive-Clock-Gating-for-RISC-V-Low-Power-Cores/openroad/sky130hd/dvfs_demo_top/config.mk
```

The design uses:

- Platform: `sky130hd`
- Top module: `dvfs_demo_top`
- Clock: `clk_i`
- Target period: 20 ns

## Functional Smoke Test

OpenROAD reports physical-design metrics. Use the existing smoke test for RTL behavior:

```sh
cd sim/smoke
make test
```
