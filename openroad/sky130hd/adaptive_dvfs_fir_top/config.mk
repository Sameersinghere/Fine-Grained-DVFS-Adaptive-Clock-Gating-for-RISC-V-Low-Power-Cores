export DESIGN_NICKNAME = adaptive_dvfs_fir_top
export DESIGN_NAME = adaptive_dvfs_fir_top
export PLATFORM = sky130hd

export REPO_HOME := $(abspath $(dir $(lastword $(MAKEFILE_LIST)))/../../..)

export VERILOG_FILES = \
  $(REPO_HOME)/rtl/pmu/workload_monitor.sv \
  $(REPO_HOME)/rtl/pmu/voltage_regulator.sv \
  $(REPO_HOME)/rtl/clocking/icg_controller.sv \
  $(REPO_HOME)/rtl/accelerator/low_power_fir.sv \
  $(REPO_HOME)/rtl/top/adaptive_dvfs_fir_top.sv

export SDC_FILE = $(REPO_HOME)/openroad/sky130hd/adaptive_dvfs_fir_top/constraint.sdc

export CORE_UTILIZATION = 35
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN = 2
export PLACE_DENSITY = 0.52
