// Include paths
+incdir+../../rtl/core/ibex/rtl
+incdir+../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim/rtl
+incdir+../../rtl/core/ibex/vendor/lowrisc_ip/dv/sv/dv_utils

// Packages
../../rtl/core/ibex/dv/uvm/core_ibex/common/prim/prim_pkg.sv
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_util_pkg.sv
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_mubi_pkg.sv
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_pkg.sv
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_ram_1p_pkg.sv
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_cipher_pkg.sv
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_count_pkg.sv
../../rtl/core/ibex/rtl/ibex_pkg.sv

// Primitives (using generic/behavioral implementations for simulation)
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_assert.sv
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_assert_dummy_macros.svh
../../rtl/core/ibex/dv/uvm/core_ibex/common/prim/prim_buf.sv
../../rtl/core/ibex/dv/uvm/core_ibex/common/prim/prim_clock_gating.sv
../../rtl/core/ibex/dv/uvm/core_ibex/common/prim/prim_flop.sv
../../rtl/core/ibex/dv/uvm/core_ibex/common/prim/prim_ram_1p.sv
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim_generic/rtl/prim_generic_buf.sv
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim_generic/rtl/prim_generic_clock_gating.sv
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim_generic/rtl/prim_generic_flop.sv
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim_generic/rtl/prim_generic_ram_1p.sv
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_ram_1p_scr.sv
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_lfsr.sv
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_prince.sv
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_39_32_enc.sv
../../rtl/core/ibex/vendor/lowrisc_ip/ip/prim/rtl/prim_secded_inv_39_32_dec.sv

// Ibex Core Files
../../rtl/core/ibex/rtl/ibex_alu.sv
../../rtl/core/ibex/rtl/ibex_branch_predict.sv
../../rtl/core/ibex/rtl/ibex_compressed_decoder.sv
../../rtl/core/ibex/rtl/ibex_controller.sv
../../rtl/core/ibex/rtl/ibex_cs_registers.sv
../../rtl/core/ibex/rtl/ibex_csr.sv
../../rtl/core/ibex/rtl/ibex_counter.sv
../../rtl/core/ibex/rtl/ibex_decoder.sv
../../rtl/core/ibex/rtl/ibex_dummy_instr.sv
../../rtl/core/ibex/rtl/ibex_ex_block.sv
../../rtl/core/ibex/rtl/ibex_fetch_fifo.sv
../../rtl/core/ibex/rtl/ibex_icache.sv
../../rtl/core/ibex/rtl/ibex_id_stage.sv
../../rtl/core/ibex/rtl/ibex_if_stage.sv
../../rtl/core/ibex/rtl/ibex_load_store_unit.sv
../../rtl/core/ibex/rtl/ibex_lockstep.sv
../../rtl/core/ibex/rtl/ibex_multdiv_fast.sv
../../rtl/core/ibex/rtl/ibex_multdiv_slow.sv
../../rtl/core/ibex/rtl/ibex_pmp.sv
../../rtl/core/ibex/rtl/ibex_prefetch_buffer.sv
../../rtl/core/ibex/rtl/ibex_register_file_ff.sv
../../rtl/core/ibex/rtl/ibex_wb_stage.sv
../../rtl/core/ibex/rtl/ibex_core.sv
../../rtl/core/ibex/rtl/ibex_top.sv

// Top Wrapper
../../rtl/top/ibex_top_wrapper.sv

// Clocking
../../rtl/clocking/icg_controller.sv
../../rtl/clocking/cdc_fifo_gray.sv

// PMU
../../rtl/pmu/pmu_controller.sv
../../rtl/pmu/voltage_regulator.sv
