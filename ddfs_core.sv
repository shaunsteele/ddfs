// ddfs_core.sv

`default_nettype none

module ddfs_core # (
    parameter int PA_LEN = 30,      // phase accumulator resolution
    parameter int ROM_DLEN = 16,    // ROM output data resolution
    parameter int PCM_LEN = 8      // 
)(
    input var logic                     sys_clk,
    input var logic                     sys_rstn,

    input var logic                     i_en,

    input var logic     [PA_LEN-1:0]    i_freq_ctrl,

    output var logic    [PCM_LEN-1:0]   o_pcm
);

logic [PA_LEN-1:0]  pa_phase_reg;

phase_accumulator # (
    .LEN    (PA_LEN)
) u_PA (
    .sys_clk        (sys_clk),
    .sys_rstn       (sys_rstn),
    .i_en           (i_en),
    .i_phase_rst    (1'b0),
    .i_freq_ctrl    (i_freq_ctrl),
    .o_phase_reg    (pa_phase_reg)
);

wave_rom # (
    .DLEN   (ROM_DLEN),
    .ALEN   (ROM_ALEN)
) u_WROM (
    .sys_clk    (sys_clk),
    .i_raddr    (pa_phase_reg[PA_LEN-1:PA_LEN-ROM_ALEN]),
    .o_rdata    (o_pcm)
);

endmodule
