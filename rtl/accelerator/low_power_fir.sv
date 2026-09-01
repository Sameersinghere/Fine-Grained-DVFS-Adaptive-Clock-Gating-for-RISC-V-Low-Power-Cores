module low_power_fir #(
  parameter int DATA_WIDTH = 16,
  parameter int COEFF_WIDTH = 16,
  parameter int TAP_COUNT = 4
) (
  input  logic                                      clk_i,
  input  logic                                      rst_ni,
  input  logic                                      sample_valid_i,
  input  logic signed [DATA_WIDTH-1:0]             sample_i,
  input  logic signed [COEFF_WIDTH-1:0]            coeff0_i,
  input  logic signed [COEFF_WIDTH-1:0]            coeff1_i,
  input  logic signed [COEFF_WIDTH-1:0]            coeff2_i,
  input  logic signed [COEFF_WIDTH-1:0]            coeff3_i,
  output logic                                      result_valid_o,
  output logic signed [DATA_WIDTH+COEFF_WIDTH+1:0] result_o
);

  logic signed [DATA_WIDTH-1:0] delay_q [0:TAP_COUNT-1];

  integer i;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      for (i = 0; i < TAP_COUNT; i = i + 1) begin
        delay_q[i] <= '0;
      end
      result_valid_o <= 1'b0;
      result_o       <= '0;
    end else begin
      result_valid_o <= sample_valid_i;

      if (sample_valid_i) begin
        delay_q[0] <= sample_i;
        delay_q[1] <= delay_q[0];
        delay_q[2] <= delay_q[1];
        delay_q[3] <= delay_q[2];

        result_o <= (sample_i   * coeff0_i) +
                    (delay_q[0] * coeff1_i) +
                    (delay_q[1] * coeff2_i) +
                    (delay_q[2] * coeff3_i);
      end
    end
  end

endmodule
