module ibex_top_wrapper (
  input  logic        clk_i,
  input  logic        rst_ni,

  // Instruction memory interface
  output logic        instr_req_o,
  input  logic        instr_gnt_i,
  input  logic        instr_rvalid_i,
  output logic [31:0] instr_addr_o,
  input  logic [31:0] instr_rdata_i,
  input  logic        instr_err_i,

  // Data memory interface
  output logic        data_req_o,
  input  logic        data_gnt_i,
  input  logic        data_rvalid_i,
  output logic        data_we_o,
  output logic [3:0]  data_be_o,
  output logic [31:0] data_addr_o,
  output logic [31:0] data_wdata_o,
  input  logic [31:0] data_rdata_i,
  input  logic        data_err_i,
  
  // Power status
  output logic        core_sleep_o,
  
  // DVFS Monitoring (Optional)
  output logic [1:0]  voltage_level_fe_o,
  output logic [1:0]  freq_level_fe_o,
  output logic [1:0]  voltage_level_ex_o,
  output logic [1:0]  freq_level_ex_o,
  output logic [1:0]  voltage_level_lsu_o,
  output logic [1:0]  freq_level_lsu_o,
  
  // Regulator Status
  output logic [1:0]  actual_voltage_fe_o,
  output logic [1:0]  actual_voltage_ex_o,
  output logic [1:0]  actual_voltage_lsu_o,
  output logic        stable_fe_o,
  output logic        stable_ex_o,
  output logic        stable_lsu_o
);

  // Tie-offs for unused inputs
  logic [31:0] hart_id_i = 32'b0;
  logic [31:0] boot_addr_i = 32'h0000_0000;
  logic        irq_software_i = 1'b0;
  logic        irq_timer_i = 1'b0;
  logic        irq_external_i = 1'b0;
  logic [14:0] irq_fast_i = 15'b0;
  logic        irq_nm_i = 1'b0;
  logic        debug_req_i = 1'b0;
  logic        fetch_enable_i = 1'b1; // Enable fetch
  logic        test_en_i = 1'b0;
  
  // Clocks
  logic        clk_fe;  // Front-end clock
  logic        clk_ex;  // Execution clock
  logic        clk_lsu; // LSU clock

  // Clock Dividers (Simulation of DVFS)
  // Level 2: Div 1 (Full)
  // Level 1: Div 2
  // Level 0: Div 4
  
  logic        clk_fe_ungated, clk_ex_ungated, clk_lsu_ungated;
  logic [1:0]  cnt_fe, cnt_ex, cnt_lsu;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      cnt_fe <= 0;
      cnt_ex <= 0;
      cnt_lsu <= 0;
    end else begin
      cnt_fe <= cnt_fe + 1;
      cnt_ex <= cnt_ex + 1;
      cnt_lsu <= cnt_lsu + 1;
    end
  end

  always_comb begin
    case (freq_level_fe_o)
      2'b10:   clk_fe_ungated = clk_i;       // Div 1
      2'b01:   clk_fe_ungated = cnt_fe[0];   // Div 2
      default: clk_fe_ungated = cnt_fe[1];   // Div 4
    endcase
    
    case (freq_level_ex_o)
      2'b10:   clk_ex_ungated = clk_i;
      2'b01:   clk_ex_ungated = cnt_ex[0];
      default: clk_ex_ungated = cnt_ex[1];
    endcase
    
    case (freq_level_lsu_o)
      2'b10:   clk_lsu_ungated = clk_i;
      2'b01:   clk_lsu_ungated = cnt_lsu[0];
      default: clk_lsu_ungated = cnt_lsu[1];
    endcase
  end

  // Wake-up logic: OR of all interrupt sources
  logic        wake_req;
  assign wake_req = irq_software_i | irq_timer_i | irq_external_i | irq_fast_i != '0 | irq_nm_i | debug_req_i;

  // Intelligent Clock Gating Controllers (One per domain)
  
  // Domain 1: Front-end
  icg_controller u_icg_fe (
    .clk_i      (clk_fe_ungated),
    .rst_ni     (rst_ni),
    .sleep_i    (core_sleep_o), // Global sleep for now
    .wake_req_i (wake_req),
    .clk_o      (clk_fe)
  );

  // Domain 2: Execution
  icg_controller u_icg_ex (
    .clk_i      (clk_ex_ungated),
    .rst_ni     (rst_ni),
    .sleep_i    (core_sleep_o),
    .wake_req_i (wake_req),
    .clk_o      (clk_ex)
  );

  // Domain 3: Memory
  icg_controller u_icg_lsu (
    .clk_i      (clk_lsu_ungated),
    .rst_ni     (rst_ni),
    .sleep_i    (core_sleep_o),
    .wake_req_i (wake_req),
    .clk_o      (clk_lsu)
  );

  // PMU Signals
  logic        pmu_req;
  logic        pmu_rvalid;
  logic [31:0] pmu_rdata;

  // Address Decoding
  // PMU Base Address: 0x8000_0000
  assign pmu_req = data_req_o && (data_addr_o[31:28] == 4'h8);

  // PMU Controller
  pmu_controller u_pmu (
    .clk_i           (clk_i), // PMU runs on always-on clock
    .rst_ni          (rst_ni),
    .req_i           (pmu_req),
    .write_i         (data_we_o),
    .addr_i          (data_addr_o),
    .wdata_i         (data_wdata_o),
    .rvalid_o        (pmu_rvalid),
    .rdata_o         (pmu_rdata),
    
    .voltage_level_fe_o (voltage_level_fe_o), // These are now requests to the regulators
    .freq_level_fe_o    (freq_level_fe_o),
    .voltage_level_ex_o (voltage_level_ex_o),
    .freq_level_ex_o    (freq_level_ex_o),
    .voltage_level_lsu_o(voltage_level_lsu_o),
    .freq_level_lsu_o   (freq_level_lsu_o)
  );

  voltage_regulator #(.TRANSITION_DELAY(20)) u_vreg_fe (
    .clk_i(clk_i),
    .rst_ni(rst_ni),
    .req_voltage_level_i(voltage_level_fe_o),
    .actual_voltage_level_o(actual_voltage_fe_o),
    .stable_o(stable_fe_o)
  );

  voltage_regulator #(.TRANSITION_DELAY(20)) u_vreg_ex (
    .clk_i(clk_i),
    .rst_ni(rst_ni),
    .req_voltage_level_i(voltage_level_ex_o),
    .actual_voltage_level_o(actual_voltage_ex_o),
    .stable_o(stable_ex_o)
  );

  voltage_regulator #(.TRANSITION_DELAY(20)) u_vreg_lsu (
    .clk_i(clk_i),
    .rst_ni(rst_ni),
    .req_voltage_level_i(voltage_level_lsu_o),
    .actual_voltage_level_o(actual_voltage_lsu_o),
    .stable_o(stable_lsu_o)
  );

  // Muxing Data Response (PMU vs External)
  logic        data_rvalid_mux;
  logic [31:0] data_rdata_mux;

  // Simple mux based on where the request went. 
  // Note: This assumes 1-cycle response from PMU and strict ordering.
  // For a real system, we'd need more complex arbitration or a bus.
  assign data_rvalid_mux = (pmu_req) ? pmu_rvalid : data_rvalid_i;
  assign data_rdata_mux  = (pmu_req) ? pmu_rdata  : data_rdata_i;

  ibex_top #(
    .DmHaltAddr(32'h1A110800),
    .DmExceptionAddr(32'h1A110808)
  ) u_ibex_top (
    .clk_i(clk_fe),     // Domain 1
    .clk_ex_i(clk_ex),  // Domain 2
    .clk_lsu_i(clk_lsu),// Domain 3
    .rst_ni(rst_ni),
    .test_en_i(test_en_i),
    .ram_cfg_i('0),
    .hart_id_i(hart_id_i),
    .boot_addr_i(boot_addr_i),

    .instr_req_o(instr_req_o),
    .instr_gnt_i(instr_gnt_i),
    .instr_rvalid_i(instr_rvalid_i),
    .instr_addr_o(instr_addr_o),
    .instr_rdata_i(instr_rdata_i),
    .instr_rdata_intg_i('0),
    .instr_err_i(instr_err_i),

    .data_req_o(data_req_o),
    .data_gnt_i(data_gnt_i),
    .data_rvalid_i(data_rvalid_mux), // Muxed response
    .data_we_o(data_we_o),
    .data_be_o(data_be_o),
    .data_addr_o(data_addr_o),
    .data_wdata_o(data_wdata_o),
    .data_wdata_intg_o(),
    .data_rdata_i(data_rdata_mux),   // Muxed response
    .data_rdata_intg_i('0),
    .data_err_i(data_err_i),

    .irq_software_i(irq_software_i),
    .irq_timer_i(irq_timer_i),
    .irq_external_i(irq_external_i),
    .irq_fast_i(irq_fast_i),
    .irq_nm_i(irq_nm_i),

    .scramble_key_valid_i(1'b0),
    .scramble_key_i('0),
    .scramble_nonce_i('0),
    .scramble_req_o(),

    .debug_req_i(debug_req_i),
    .crash_dump_o(),
    .double_fault_seen_o(),

    .fetch_enable_i(ibex_pkg::ibex_mubi_t'(fetch_enable_i)),
    .alert_minor_o(),
    .alert_major_internal_o(),
    .alert_major_bus_o(),
    .core_sleep_o(core_sleep_o),
    .scan_rst_ni(1'b1)
  );

endmodule
