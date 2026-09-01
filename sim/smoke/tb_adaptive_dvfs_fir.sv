module tb_adaptive_dvfs_fir;
  logic clk;
  logic rst_ni;
  logic sample_valid;
  logic signed [15:0] sample;
  logic result_valid;
  logic signed [33:0] result;
  logic gated_clk;
  logic [1:0] requested_voltage;
  logic [1:0] actual_voltage;
  logic voltage_stable;
  logic [1:0] adaptive_perf_level;
  logic auto_sleep;
  logic [7:0] activity_count;

  adaptive_dvfs_fir_top dut (
    .clk_i(clk),
    .rst_ni(rst_ni),
    .sample_valid_i(sample_valid),
    .sample_i(sample),
    .result_valid_o(result_valid),
    .result_o(result),
    .gated_clk_o(gated_clk),
    .requested_voltage_o(requested_voltage),
    .actual_voltage_o(actual_voltage),
    .voltage_stable_o(voltage_stable),
    .adaptive_perf_level_o(adaptive_perf_level),
    .auto_sleep_o(auto_sleep),
    .activity_count_o(activity_count)
  );

  initial clk = 1'b0;
  always #5 clk = ~clk;

  initial begin
    $dumpfile("build/tb_adaptive_dvfs_fir.vcd");
    $dumpvars(0, tb_adaptive_dvfs_fir);
  end

  task send_sample;
    input signed [15:0] value;
    input signed [33:0] expected;
    begin
      @(negedge clk);
      sample_valid = 1'b1;
      sample = value;
      @(posedge clk);
      #1;
      if (!result_valid) $fatal(1, "FIR did not produce a valid output");
      if (result !== expected) $fatal(1, "Expected FIR result %0d got %0d", expected, result);
      @(negedge clk);
      sample_valid = 1'b0;
    end
  endtask

  task send_burst;
    begin
      @(negedge clk);
      sample_valid = 1'b1;

      sample = 16'sd1;
      @(posedge clk);
      #1;
      if (!result_valid || result !== 34'sd1) $fatal(1, "Burst sample 1 failed");

      @(negedge clk);
      sample = 16'sd2;
      @(posedge clk);
      #1;
      if (!result_valid || result !== 34'sd4) $fatal(1, "Burst sample 2 failed");

      @(negedge clk);
      sample = 16'sd3;
      @(posedge clk);
      #1;
      if (!result_valid || result !== 34'sd10) $fatal(1, "Burst sample 3 failed");

      @(negedge clk);
      sample = 16'sd4;
      @(posedge clk);
      #1;
      if (!result_valid || result !== 34'sd20) $fatal(1, "Burst sample 4 failed");

      @(negedge clk);
      sample = 16'sd5;
      @(posedge clk);
      #1;
      if (!result_valid || result !== 34'sd30) $fatal(1, "Burst sample 5 failed");

      @(negedge clk);
      sample = 16'sd6;
      @(posedge clk);
      #1;
      if (!result_valid || result !== 34'sd40) $fatal(1, "Burst sample 6 failed");

      @(negedge clk);
      sample = 16'sd7;
      @(posedge clk);
      #1;
      if (!result_valid || result !== 34'sd50) $fatal(1, "Burst sample 7 failed");

      @(negedge clk);
      sample = 16'sd8;
      @(posedge clk);
      #1;
      if (!result_valid || result !== 34'sd60) $fatal(1, "Burst sample 8 failed");

      @(negedge clk);
      sample = 16'sd9;
      @(posedge clk);
      #1;
      if (!result_valid || result !== 34'sd70) $fatal(1, "Burst sample 9 failed");

      @(negedge clk);
      sample = 16'sd10;
      @(posedge clk);
      #1;
      if (!result_valid || result !== 34'sd80) $fatal(1, "Burst sample 10 failed");

      @(negedge clk);
      sample = 16'sd11;
      @(posedge clk);
      #1;
      if (!result_valid || result !== 34'sd90) $fatal(1, "Burst sample 11 failed");

      @(negedge clk);
      sample = 16'sd12;
      @(posedge clk);
      #1;
      if (!result_valid || result !== 34'sd100) $fatal(1, "Burst sample 12 failed");

      @(negedge clk);
      sample_valid = 1'b0;
    end
  endtask

  initial begin
    rst_ni = 1'b0;
    sample_valid = 1'b0;
    sample = 16'sd0;

    repeat (3) @(posedge clk);
    rst_ni = 1'b1;
    repeat (2) @(posedge clk);

    if (adaptive_perf_level !== 2'b01) $fatal(1, "Policy should reset to nominal");
    if (requested_voltage !== 2'b01) $fatal(1, "Requested voltage should reset to nominal");

    repeat (10) @(posedge clk);
    if (adaptive_perf_level !== 2'b00) $fatal(1, "Idle window should request low-power mode");
    if (!auto_sleep) $fatal(1, "Idle window should request clock gating sleep");

    send_burst();
    if (auto_sleep) $fatal(1, "Activity should wake the FIR domain");

    repeat (2) @(posedge clk);
    if (adaptive_perf_level !== 2'b10) $fatal(1, "Burst workload should request high-performance mode");
    if (requested_voltage !== 2'b10) $fatal(1, "Voltage request should follow adaptive policy");
    if (voltage_stable) $fatal(1, "Voltage regulator should enter transition after high request");

    repeat (6) @(posedge clk);
    if (actual_voltage !== 2'b10 || !voltage_stable) $fatal(1, "Voltage regulator did not settle at high level");

    repeat (10) @(posedge clk);
    if (adaptive_perf_level !== 2'b00) $fatal(1, "Post-burst idle should return to low-power mode");
    if (!auto_sleep) $fatal(1, "Post-burst idle should gate the FIR clock");
    @(negedge clk);
    #1;
    if (gated_clk !== 1'b0) $fatal(1, "Gated clock should be held low during automatic sleep");

    $display("tb_adaptive_dvfs_fir passed");
    $finish;
  end
endmodule
