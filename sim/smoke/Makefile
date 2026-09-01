IVERILOG ?= iverilog
VVP ?= vvp

RTL = ../../rtl
SOURCES = \
	$(RTL)/pmu/pmu_controller.sv \
	$(RTL)/pmu/workload_monitor.sv \
	$(RTL)/pmu/voltage_regulator.sv \
	$(RTL)/clocking/icg_controller.sv \
	$(RTL)/clocking/cdc_fifo_gray.sv \
	$(RTL)/accelerator/low_power_fir.sv \
	$(RTL)/top/dvfs_demo_top.sv

ADAPTIVE_SOURCES = \
	$(RTL)/pmu/workload_monitor.sv \
	$(RTL)/pmu/voltage_regulator.sv \
	$(RTL)/clocking/icg_controller.sv \
	$(RTL)/accelerator/low_power_fir.sv \
	$(RTL)/top/adaptive_dvfs_fir_top.sv

.PHONY: test waveforms clean

test: build/tb_power_blocks.vvp build/tb_adaptive_dvfs_fir.vvp
	$(VVP) build/tb_power_blocks.vvp
	$(VVP) build/tb_adaptive_dvfs_fir.vvp

waveforms: test
	@echo "Waveforms:"
	@echo "  build/tb_power_blocks.vcd"
	@echo "  build/tb_adaptive_dvfs_fir.vcd"

build:
	mkdir -p build

build/tb_power_blocks.vvp: build $(SOURCES) tb_power_blocks.sv
	$(IVERILOG) -g2012 -o $@ $(SOURCES) tb_power_blocks.sv

build/tb_adaptive_dvfs_fir.vvp: build $(ADAPTIVE_SOURCES) tb_adaptive_dvfs_fir.sv
	$(IVERILOG) -g2012 -o $@ $(ADAPTIVE_SOURCES) tb_adaptive_dvfs_fir.sv

clean:
	rm -rf build
