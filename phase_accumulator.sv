// phase_accumulator.sv

`default_nettype none

module phase_accumulator # (
    parameter int LEN = 32
) (
    input var logic                 sys_clk,
    input var logic                 sys_rstn,

    input var logic                 i_en,
    input var logic                 i_phase_rst,

    input var logic     [LEN-1:0]   i_freq_ctrl,
    output var logic    [LEN-1:0]   o_phase_reg,
);


logic [LEN-1:0] phase_acc;
logic [LEN-1:0] phase_reg = 0;

always_comb begin
    if (i_en) begin
        phase_acc = phase_reg + i_freq_ctrl;
    end else begin
        phase_acc = phase_reg;
    end
end

always_ff @(posedge sys_clk) begin
    if (i_phase_rst) begin
        phase_reg <= 0;
    end else begin
        phase_reg <= phase_acc;
    end

    if (!sys_rstn) begin
        phase_reg <= 0;
    end
end

assign o_phase_reg = phase_reg;

endmodule