module workload_monitor #(
  parameter int WINDOW_CYCLES = 8,
  parameter int HIGH_THRESHOLD = 5,
  parameter int LOW_THRESHOLD = 2,
  parameter int IDLE_THRESHOLD = 8
) (
  input  logic       clk_i,
  input  logic       rst_ni,
  input  logic       activity_i,
  output logic [1:0] perf_level_o,
  output logic       sleep_req_o,
  output logic [7:0] activity_count_o
);

  localparam int WINDOW_COUNTER_WIDTH = $clog2(WINDOW_CYCLES);
  localparam int IDLE_COUNTER_WIDTH = $clog2(IDLE_THRESHOLD + 1);
  localparam logic [WINDOW_COUNTER_WIDTH-1:0] WINDOW_LAST = WINDOW_CYCLES - 1;
  localparam logic [IDLE_COUNTER_WIDTH-1:0] IDLE_MAX = IDLE_THRESHOLD;

  logic [WINDOW_COUNTER_WIDTH-1:0] window_q;
  logic [7:0] activity_count_q;
  logic [IDLE_COUNTER_WIDTH-1:0] idle_count_q;
  logic [1:0] perf_level_q;
  logic sleep_req_q;

  assign perf_level_o = perf_level_q;
  assign sleep_req_o = sleep_req_q;
  assign activity_count_o = activity_count_q;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      window_q         <= '0;
      activity_count_q <= '0;
      idle_count_q     <= '0;
      perf_level_q     <= 2'b01;
      sleep_req_q      <= 1'b0;
    end else begin
      if (activity_i) begin
        idle_count_q <= '0;
        sleep_req_q  <= 1'b0;
      end else if (idle_count_q < IDLE_MAX) begin
        idle_count_q <= idle_count_q + 1'b1;
      end else begin
        sleep_req_q <= 1'b1;
      end

      if (window_q == WINDOW_LAST) begin
        if ((activity_count_q + activity_i) >= HIGH_THRESHOLD[7:0]) begin
          perf_level_q <= 2'b10;
        end else if ((activity_count_q + activity_i) <= LOW_THRESHOLD[7:0]) begin
          perf_level_q <= 2'b00;
        end else begin
          perf_level_q <= 2'b01;
        end

        window_q         <= '0;
        activity_count_q <= '0;
      end else begin
        window_q <= window_q + 1'b1;
        if (activity_i) begin
          activity_count_q <= activity_count_q + 1'b1;
        end
      end
    end
  end

endmodule
