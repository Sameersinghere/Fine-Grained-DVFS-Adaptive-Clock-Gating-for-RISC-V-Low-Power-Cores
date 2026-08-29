module dvfs_demo_top (
  input  logic        clk_i,
  input  logic        rst_ni,
  input  logic        pmu_req_i,
  input  logic        pmu_write_i,
  input  logic [31:0] pmu_addr_i,
  input  logic [31:0] pmu_wdata_i,
  input  logic        domain_sleep_i,
  input  logic        wake_req_i,
  output logic        pmu_rvalid_o,
  output logic [31:0] pmu_rdata_o,
  output logic        gated_clk_o,
  output logic [1:0]  voltage_level_fe_o,
  output logic [1:0]  actual_voltage_fe_o,
  output logic        voltage_stable_fe_o
);

  logic [1:0] freq_level_fe;
  logic [1:0] voltage_level_ex;
  logic [1:0] freq_level_ex;
  logic [1:0] voltage_level_lsu;
  logic [1:0] freq_level_lsu;

  pmu_controller u_pmu (
    .clk_i(clk_i),
    .rst_ni(rst_ni),
    .req_i(pmu_req_i),
    .write_i(pmu_write_i),
    .addr_i(pmu_addr_i),
    .wdata_i(pmu_wdata_i),
    .rvalid_o(pmu_rvalid_o),
    .rdata_o(pmu_rdata_o),
    .voltage_level_fe_o(voltage_level_fe_o),
    .freq_level_fe_o(freq_level_fe),
    .voltage_level_ex_o(voltage_level_ex),
    .freq_level_ex_o(freq_level_ex),
    .voltage_level_lsu_o(voltage_level_lsu),
    .freq_level_lsu_o(freq_level_lsu)
  );

  icg_controller u_icg (
    .clk_i(clk_i),
    .rst_ni(rst_ni),
    .sleep_i(domain_sleep_i),
    .wake_req_i(wake_req_i),
    .clk_o(gated_clk_o)
  );

  voltage_regulator #(
    .TRANSITION_DELAY(4)
  ) u_vreg_fe (
    .clk_i(clk_i),
    .rst_ni(rst_ni),
    .req_voltage_level_i(voltage_level_fe_o),
    .actual_voltage_level_o(actual_voltage_fe_o),
    .stable_o(voltage_stable_fe_o)
  );

endmodule
