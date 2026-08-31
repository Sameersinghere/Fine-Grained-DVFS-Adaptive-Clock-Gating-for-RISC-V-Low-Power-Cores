IVERILOG ?= iverilog
VVP ?= vvp

RTL = ../../rtl
SOURCES = \
	$(RTL)/pmu/pmu_controller.sv \
	$(RTL)/pmu/voltage_regulator.sv \
	$(RTL)/clocking/icg_controller.sv \
	$(RTL)/clocking/cdc_fifo_gray.sv \
	$(RTL)/top/dvfs_demo_top.sv

.PHONY: test waveforms clean

test: build/tb_power_blocks.vvp
	$(VVP) build/tb_power_blocks.vvp

waveforms: test
	@echo "Waveforms:"
	@echo "  build/tb_power_blocks.vcd"

build:
	mkdir -p build

build/tb_power_blocks.vvp: build $(SOURCES) tb_power_blocks.sv
	$(IVERILOG) -g2012 -o $@ $(SOURCES) tb_power_blocks.sv

clean:
	rm -rf build
