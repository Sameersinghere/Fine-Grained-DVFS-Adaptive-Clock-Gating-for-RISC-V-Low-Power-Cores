#include "Vibex_top_wrapper.h"
#include "verilated.h"
#include "verilated_vcd_c.h" // Required for tracing

#include <fstream>
#include <iomanip>
#include <iostream>
#include <vector>

int main(int argc, char **argv) {
  Verilated::commandArgs(argc, argv);
  Verilated::traceEverOn(true); // Enable tracing

  Vibex_top_wrapper *top = new Vibex_top_wrapper;
  VerilatedVcdC *tfp = new VerilatedVcdC;
  top->trace(tfp, 99); // Trace 99 levels of hierarchy
  tfp->open("sim.vcd");

  // Load binary file
  std::ifstream file("../../sw/simple_test.bin",
                     std::ios::binary | std::ios::ate);
  if (!file) {
    std::cerr << "Error: Could not open ../../sw/simple_test.bin" << std::endl;
    return 1;
  }
  std::streamsize size = file.tellg();
  file.seekg(0, std::ios::beg);

  std::vector<char> mem(65536, 0); // 64KB memory
  if (file.read(mem.data(), size)) {
    std::cout << "Loaded " << size << " bytes into memory." << std::endl;
  }

  // Initialize inputs
  top->clk_i = 0;
  top->rst_ni = 0;
  top->instr_gnt_i = 1;
  top->instr_rvalid_i = 0;
  top->data_gnt_i = 1;
  top->data_rvalid_i = 0;

  vluint64_t main_time = 0;

  // Reset sequence
  for (int i = 0; i < 10; i++) {
    top->clk_i = !top->clk_i;
    top->eval();
    tfp->dump(main_time++); // Dump wave
  }
  top->rst_ni = 1;

  bool sleeping = false;

  // Run simulation
  for (int i = 0; i < 2000; i++) { // Increased simulation time
    top->clk_i = !top->clk_i;

    if (top->clk_i) {
      // Monitor Core Sleep and Voltage Regulators
      if (top->core_sleep_o && !sleeping) {
        std::cout << "Core is SLEEPING at cycle " << (main_time / 2)
                  << std::endl;
        std::cout << "  Regulator Status:" << std::endl;
        std::cout << "  FE:  " << (int)top->actual_voltage_fe_o
                  << "V (Stable: " << (int)top->stable_fe_o << ")" << std::endl;
        std::cout << "  EX:  " << (int)top->actual_voltage_ex_o
                  << "V (Stable: " << (int)top->stable_ex_o << ")" << std::endl;
        std::cout << "  LSU: " << (int)top->actual_voltage_lsu_o
                  << "V (Stable: " << (int)top->stable_lsu_o << ")"
                  << std::endl;
        sleeping = true;
      } else if (!top->core_sleep_o && sleeping) {
        std::cout << "Core WOKE UP at cycle " << (main_time / 2) << std::endl;
        sleeping = false;
      }

      // Instruction Memory Response
      if (top->instr_req_o) {
        uint32_t addr = top->instr_addr_o - 0x00100000; // Offset from base
        if (addr < mem.size()) {
          uint32_t data = 0;
          // Read 4 bytes (little endian)
          data |= (uint8_t)mem[addr + 0] << 0;
          data |= (uint8_t)mem[addr + 1] << 8;
          data |= (uint8_t)mem[addr + 2] << 16;
          data |= (uint8_t)mem[addr + 3] << 24;

          top->instr_rvalid_i = 1;
          top->instr_rdata_i = data;
        } else {
          top->instr_rvalid_i = 0; // Out of bounds
        }
      } else {
        top->instr_rvalid_i = 0;
      }
    }

    top->eval();
    tfp->dump(main_time++); // Dump wave
  }

  tfp->close();
  delete top;
  return 0;
}
