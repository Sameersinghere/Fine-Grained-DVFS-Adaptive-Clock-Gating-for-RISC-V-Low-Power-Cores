module tb_power_blocks;
  logic clk;
  logic rst_ni;
  logic req;
  logic write;
  logic [31:0] addr;
  logic [31:0] wdata;
  logic sleep;
  logic wake;
  logic rvalid;
  logic [31:0] rdata;
  logic gated_clk;
  logic [1:0] req_voltage;
  logic [1:0] actual_voltage;
  logic stable;

  dvfs_demo_top dut (
    .clk_i(clk),
    .rst_ni(rst_ni),
    .pmu_req_i(req),
    .pmu_write_i(write),
    .pmu_addr_i(addr),
    .pmu_wdata_i(wdata),
    .domain_sleep_i(sleep),
    .wake_req_i(wake),
    .pmu_rvalid_o(rvalid),
    .pmu_rdata_o(rdata),
    .gated_clk_o(gated_clk),
    .voltage_level_fe_o(req_voltage),
    .actual_voltage_fe_o(actual_voltage),
    .voltage_stable_fe_o(stable)
  );

  initial clk = 1'b0;
  always #5 clk = ~clk;

  initial begin
    $dumpfile("build/tb_power_blocks.vcd");
    $dumpvars(0, tb_power_blocks);
  end

  task pmu_write;
    input [31:0] a;
    input [31:0] d;
    begin
      @(negedge clk);
      req = 1'b1;
      write = 1'b1;
      addr = a;
      wdata = d;
      @(negedge clk);
      req = 1'b0;
      write = 1'b0;
    end
  endtask

  task pmu_read;
    input [31:0] a;
    begin
      @(negedge clk);
      req = 1'b1;
      write = 1'b0;
      addr = a;
      @(posedge clk);
      #1;
      if (!rvalid) $fatal(1, "PMU did not assert rvalid");
      @(negedge clk);
      req = 1'b0;
    end
  endtask

  initial begin
    rst_ni = 1'b0;
    req = 1'b0;
    write = 1'b0;
    addr = 32'h8000_0000;
    wdata = 32'd0;
    sleep = 1'b0;
    wake = 1'b0;
    repeat (3) @(posedge clk);
    rst_ni = 1'b1;
    repeat (2) @(posedge clk);

    if (req_voltage !== 2'b01) $fatal(1, "Default FE level should be nominal");
    if (actual_voltage !== 2'b01 || !stable) $fatal(1, "Voltage regulator reset failed");

    pmu_write(32'h8000_0000, 32'd2);
    @(posedge clk);
    if (req_voltage !== 2'b10) $fatal(1, "PMU write did not update FE request");
    @(posedge clk);
    if (stable) $fatal(1, "Regulator should be transitioning");

    repeat (6) @(posedge clk);
    if (actual_voltage !== 2'b10 || !stable) $fatal(1, "Regulator did not settle");

    pmu_read(32'h8000_0000);
    if (rdata[1:0] !== 2'b10) $fatal(1, "PMU readback failed");

    sleep = 1'b1;
    wake = 1'b0;
    @(negedge clk);
    #1;
    if (gated_clk !== 1'b0) $fatal(1, "Clock should be gated while sleeping");

    wake = 1'b1;
    @(negedge clk);
    @(posedge clk);
    #1;
    if (gated_clk !== 1'b1) $fatal(1, "Wake request should enable gated clock");

    $display("tb_power_blocks passed");
    $finish;
  end
endmodule
