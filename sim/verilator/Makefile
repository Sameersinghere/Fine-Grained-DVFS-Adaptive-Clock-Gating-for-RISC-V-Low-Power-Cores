# Verilator example makefile

# Check for VERILATOR_ROOT
ifeq ($(VERILATOR_ROOT),)
VERILATOR = verilator
else
export VERILATOR_ROOT
VERILATOR = $(VERILATOR_ROOT)/bin/verilator
endif

# Default target
default: run

# Project setup
TOP_MODULE = ibex_top_wrapper
RTL_DIR = ../../rtl
SIM_DIR = .
OBJ_DIR = obj_dir

# Source files
SV_SOURCE = $(RTL_DIR)/top/$(TOP_MODULE).sv
CPP_SOURCE = tb_top.cpp
FILE_LIST = ibex.f

# Verilator flags
# -Wall: Enable all warnings
# --cc: Create C++ output
# --exe: Link with C++ executable
# --build: Automatically build the C++ executable
# --trace: Enable waveform tracing (optional, good for debugging)
VERILATOR_FLAGS = -Wall --cc --exe --build --trace -Wno-fatal

# Include directories (taken from ibex.f logic, but passed to verilator)
# Note: ibex.f already contains +incdir+ flags, so we just pass the file list.

# Build target
build:
	$(VERILATOR) $(VERILATOR_FLAGS) \
		-f $(FILE_LIST) \
		--top-module $(TOP_MODULE) \
		$(CPP_SOURCE)

# Run target
run: build
	./$(OBJ_DIR)/V$(TOP_MODULE)

# Clean target
clean:
	rm -rf $(OBJ_DIR)

.PHONY: default build run clean
