module adaptive_dvfs_fir_top (
  input  logic                      clk_i,
  input  logic                      rst_ni,
  input  logic                      sample_valid_i,
  input  logic signed [15:0]        sample_i,
  output logic                      result_valid_o,
  output logic signed [33:0]        result_o,
  output logic                      gated_clk_o,
  output logic [1:0]                requested_voltage_o,
  output logic [1:0]                actual_voltage_o,
  output logic                      voltage_stable_o,
  output logic [1:0]                adaptive_perf_level_o,
  output logic                      auto_sleep_o,
  output logic [7:0]                activity_count_o
);

  workload_monitor #(
    .WINDOW_CYCLES(8),
    .HIGH_THRESHOLD(5),
    .LOW_THRESHOLD(2),
    .IDLE_THRESHOLD(8)
  ) u_workload_monitor (
    .clk_i(clk_i),
    .rst_ni(rst_ni),
    .activity_i(sample_valid_i),
    .perf_level_o(adaptive_perf_level_o),
    .sleep_req_o(auto_sleep_o),
    .activity_count_o(activity_count_o)
  );

  icg_controller u_fir_icg (
    .clk_i(clk_i),
    .rst_ni(rst_ni),
    .sleep_i(auto_sleep_o),
    .wake_req_i(sample_valid_i),
    .clk_o(gated_clk_o)
  );

  voltage_regulator #(
    .TRANSITION_DELAY(4)
  ) u_vreg_fir (
    .clk_i(clk_i),
    .rst_ni(rst_ni),
    .req_voltage_level_i(adaptive_perf_level_o),
    .actual_voltage_level_o(actual_voltage_o),
    .stable_o(voltage_stable_o)
  );

  assign requested_voltage_o = adaptive_perf_level_o;

  low_power_fir u_fir (
    .clk_i(gated_clk_o),
    .rst_ni(rst_ni),
    .sample_valid_i(sample_valid_i),
    .sample_i(sample_i),
    .coeff0_i(16'sd1),
    .coeff1_i(16'sd2),
    .coeff2_i(16'sd3),
    .coeff3_i(16'sd4),
    .result_valid_o(result_valid_o),
    .result_o(result_o)
  );

endmodule
