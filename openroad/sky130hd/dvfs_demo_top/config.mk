export DESIGN_NICKNAME = dvfs_demo_top
export DESIGN_NAME = dvfs_demo_top
export PLATFORM = sky130hd

export REPO_HOME := $(abspath $(dir $(lastword $(MAKEFILE_LIST)))/../../..)

export VERILOG_FILES = \
  $(REPO_HOME)/rtl/pmu/pmu_controller.sv \
  $(REPO_HOME)/rtl/pmu/voltage_regulator.sv \
  $(REPO_HOME)/rtl/clocking/icg_controller.sv \
  $(REPO_HOME)/rtl/top/dvfs_demo_top.sv

export SDC_FILE = $(REPO_HOME)/openroad/sky130hd/dvfs_demo_top/constraint.sdc

export CORE_UTILIZATION = 30
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN = 2
export PLACE_DENSITY = 0.50

export SYNTH_HDL_FRONTEND = slang
