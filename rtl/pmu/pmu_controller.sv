module pmu_controller (
  input  logic        clk_i,
  input  logic        rst_ni,
  
  // Interface to Core (Memory Mapped)
  input  logic        req_i,
  input  logic        write_i,
  input  logic [31:0] addr_i,
  input  logic [31:0] wdata_i,
  output logic        rvalid_o,
  output logic [31:0] rdata_o,

  // DVFS Control Signals
  output logic [1:0]  voltage_level_fe_o,
  output logic [1:0]  freq_level_fe_o,
  output logic [1:0]  voltage_level_ex_o,
  output logic [1:0]  freq_level_ex_o,
  output logic [1:0]  voltage_level_lsu_o,
  output logic [1:0]  freq_level_lsu_o
);

  // Memory Map
  // 0x00: FE Control (RW)
  // 0x04: EX Control (RW)
  // 0x08: LSU Control (RW)

  logic [1:0] perf_level_fe_q;
  logic [1:0] perf_level_ex_q;
  logic [1:0] perf_level_lsu_q;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      perf_level_fe_q  <= 2'b01; // Nominal
      perf_level_ex_q  <= 2'b01;
      perf_level_lsu_q <= 2'b01;
      rvalid_o         <= 1'b0;
      rdata_o          <= 32'b0;
    end else begin
      rvalid_o <= req_i;
      
      if (req_i && write_i) begin
        case (addr_i[3:0])
          4'h0: perf_level_fe_q  <= wdata_i[1:0];
          4'h4: perf_level_ex_q  <= wdata_i[1:0];
          4'h8: perf_level_lsu_q <= wdata_i[1:0];
          default: ;
        endcase
      end
      
      case (addr_i[3:0])
        4'h0: rdata_o <= {30'b0, perf_level_fe_q};
        4'h4: rdata_o <= {30'b0, perf_level_ex_q};
        4'h8: rdata_o <= {30'b0, perf_level_lsu_q};
        default: rdata_o <= 32'b0;
      endcase
    end
  end

  // DVFS Mapping Logic (Simplified)
  always_comb begin
    voltage_level_fe_o = perf_level_fe_q;
    freq_level_fe_o    = perf_level_fe_q;
    
    voltage_level_ex_o = perf_level_ex_q;
    freq_level_ex_o    = perf_level_ex_q;
    
    voltage_level_lsu_o = perf_level_lsu_q;
    freq_level_lsu_o    = perf_level_lsu_q;
  end

endmodule
