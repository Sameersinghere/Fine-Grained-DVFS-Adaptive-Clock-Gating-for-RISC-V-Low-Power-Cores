module icg_controller (
  input  logic clk_i,
  input  logic rst_ni,
  input  logic sleep_i,       // Core is sleeping
  input  logic wake_req_i,    // Wake-up request (e.g., interrupt)
  output logic clk_o          // Gated clock output
);

  logic clk_en;
  logic clk_en_latch;

  // Clock Enable Logic
  // Enable clock if:
  // 1. Not sleeping
  // 2. Wake request is active
  assign clk_en = (!sleep_i) || wake_req_i;

  // Latch to prevent glitches (standard ICG cell behavior)
  // In a real ASIC, this would be a specific standard cell (e.g., CGLP)
  always_latch begin
    if (!rst_ni) begin
      clk_en_latch <= 1'b1;
    end else if (!clk_i) begin
      clk_en_latch <= clk_en;
    end
  end

  // Gated Clock
  assign clk_o = clk_i & clk_en_latch;

endmodule
