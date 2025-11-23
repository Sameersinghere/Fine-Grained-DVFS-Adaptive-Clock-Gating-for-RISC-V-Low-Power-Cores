module voltage_regulator #(
  parameter int unsigned TRANSITION_DELAY = 10
) (
  input  logic       clk_i,
  input  logic       rst_ni,
  input  logic [1:0] req_voltage_level_i,
  output logic [1:0] actual_voltage_level_o,
  output logic       stable_o
);

  logic [1:0] current_level_q;
  logic [1:0] target_level_q;
  logic [31:0] timer_q;
  logic       stable_q;

  assign actual_voltage_level_o = current_level_q;
  assign stable_o = stable_q;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      current_level_q <= 2'b01; // Default Nominal
      target_level_q  <= 2'b01;
      timer_q         <= '0;
      stable_q        <= 1'b1;
    end else begin
      // Check for new request
      if (req_voltage_level_i != target_level_q) begin
        target_level_q <= req_voltage_level_i;
        stable_q       <= 1'b0;
        timer_q        <= TRANSITION_DELAY;
      end else if (!stable_q) begin
        if (timer_q > 0) begin
          timer_q <= timer_q - 1;
        end else begin
          current_level_q <= target_level_q;
          stable_q        <= 1'b1;
        end
      end
    end
  end

endmodule
