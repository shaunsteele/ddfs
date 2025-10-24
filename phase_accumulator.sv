// phase_accumulator.sv

`default_nettype none

module phase_accumulator # (
    parameter int PHASE_RES = 30
) (
    input   logic                   sys_clk,
    input   logic                   sys_rstn,

    input   logic                   i_en,
    input   logic                   i_phase_rst,

    input   logic   [PHASE_RES-1:0] i_freq_ctrl,
    output  logic   [PHASE_RES-1:0] o_phase_reg
);


logic [PHASE_RES-1:0] next_phase;
logic [PHASE_RES-1:0] phase_reg = 0;

always_comb begin
    if (i_en) begin
        next_phase = phase_reg + i_freq_ctrl;
    end else begin
        next_phase = phase_reg;
    end
end

always_ff @(posedge sys_clk) begin
    if (i_phase_rst) begin
        phase_reg <= 0;
    end else begin
        phase_reg <= next_phase;
    end

    if (!sys_rstn) begin
        phase_reg <= 0;
    end
end

assign o_phase_reg = phase_reg;

endmodule