module cdc_fifo_gray #(
  parameter integer WIDTH = 32,
  parameter integer LOG_DEPTH = 3
) (
  input  logic             src_rst_ni,
  input  logic             src_clk_i,
  input  logic [WIDTH-1:0] src_data_i,
  input  logic             src_valid_i,
  output logic             src_ready_o,

  input  logic             dst_rst_ni,
  input  logic             dst_clk_i,
  output logic [WIDTH-1:0] dst_data_o,
  output logic             dst_valid_o,
  input  logic             dst_ready_i
);

  localparam int DEPTH = 1 << LOG_DEPTH;

  // Pointers
  logic [LOG_DEPTH:0] wptr_bin, wptr_gray, wptr_gray_sync;
  logic [LOG_DEPTH:0] rptr_bin, rptr_gray, rptr_gray_sync;

  // Memory
  logic [WIDTH-1:0] mem [DEPTH];

  // ---------------------------------------------------------
  // Source Domain (Write)
  // ---------------------------------------------------------
  
  // Binary to Gray conversion
  function automatic [LOG_DEPTH:0] bin2gray(input [LOG_DEPTH:0] bin);
    return (bin >> 1) ^ bin;
  endfunction

  // Gray to Binary conversion
  function automatic [LOG_DEPTH:0] gray2bin(input [LOG_DEPTH:0] gray);
    logic [LOG_DEPTH:0] bin;
    bin = gray;
    for (int i = 1; i <= LOG_DEPTH; i++) begin
      bin = bin ^ (bin >> i);
    end
    return bin;
  endfunction

  // Synchronize Read Pointer to Source Domain
  prim_flop_2sync #(
    .Width(LOG_DEPTH + 1)
  ) u_rptr_sync (
    .clk_i (src_clk_i),
    .rst_ni(src_rst_ni),
    .d_i   (rptr_gray),
    .q_o   (rptr_gray_sync)
  );

  // Full condition: Next write pointer (gray) == Synchronized read pointer (gray)
  // Actually simpler check in binary: (wptr + 1) == rptr (but MSB inverted for full wrap)
  // Standard full check: MSB !=, 2nd MSB !=, rest ==
  logic full;
  assign full = (wptr_gray[LOG_DEPTH]     != rptr_gray_sync[LOG_DEPTH]) &&
                (wptr_gray[LOG_DEPTH-1]   != rptr_gray_sync[LOG_DEPTH-1]) &&
                (wptr_gray[LOG_DEPTH-2:0] == rptr_gray_sync[LOG_DEPTH-2:0]);

  assign src_ready_o = !full;

  always_ff @(posedge src_clk_i or negedge src_rst_ni) begin
    if (!src_rst_ni) begin
      wptr_bin  <= '0;
      wptr_gray <= '0;
    end else if (src_valid_i && !full) begin
      mem[wptr_bin[LOG_DEPTH-1:0]] <= src_data_i;
      wptr_bin  <= wptr_bin + 1;
      wptr_gray <= bin2gray(wptr_bin + 1);
    end
  end

  // ---------------------------------------------------------
  // Destination Domain (Read)
  // ---------------------------------------------------------

  // Synchronize Write Pointer to Destination Domain
  prim_flop_2sync #(
    .Width(LOG_DEPTH + 1)
  ) u_wptr_sync (
    .clk_i (dst_clk_i),
    .rst_ni(dst_rst_ni),
    .d_i   (wptr_gray),
    .q_o   (wptr_gray_sync)
  );

  // Empty condition: Read pointer (gray) == Synchronized write pointer (gray)
  logic empty;
  assign empty = (rptr_gray == wptr_gray_sync);

  assign dst_valid_o = !empty;
  assign dst_data_o  = mem[rptr_bin[LOG_DEPTH-1:0]];

  always_ff @(posedge dst_clk_i or negedge dst_rst_ni) begin
    if (!dst_rst_ni) begin
      rptr_bin  <= '0;
      rptr_gray <= '0;
    end else if (dst_ready_i && !empty) begin
      rptr_bin  <= rptr_bin + 1;
      rptr_gray <= bin2gray(rptr_bin + 1);
    end
  end

endmodule

module prim_flop_2sync #(
  parameter integer Width = 1
) (
  input  logic             clk_i,
  input  logic             rst_ni,
  input  logic [Width-1:0] d_i,
  output logic [Width-1:0] q_o
);

  logic [Width-1:0] sync_q;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      sync_q <= '0;
      q_o    <= '0;
    end else begin
      sync_q <= d_i;
      q_o    <= sync_q;
    end
  end

endmodule
