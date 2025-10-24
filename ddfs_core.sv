// ddfs_core.sv

`default_nettype none

module ddfs_core # (
    parameter string FILENAME   = "wave_rom.mem",
    parameter int PHASE_RES     = 30,   // phase accumulator resolution
    parameter int BIT_DEPTH     = 16,   // output PCM signal bit depth
    parameter int LUT_ADDRS     = 8     // LUT ROM sizing
)(
    input   logic                   sys_clk,
    input   logic                   sys_rstn,

    input   logic                   i_en,

    input   logic   [PHASE_RES-1:0] i_freq_ctrl,

    output  logic   [BIT_DEPTH-1:0] o_pcm
);

logic [PA_LEN-1:0]  pa_phase_reg;

phase_accumulator # (
    .PHASE_RES  (PHASE_RES)
) u_PA (
    .sys_clk        (sys_clk),
    .sys_rstn       (sys_rstn),
    .i_en           (i_en),
    .i_phase_rst    (1'b0),
    .i_freq_ctrl    (i_freq_ctrl),
    .o_phase_reg    (pa_phase_reg)
);

initial begin
    assert (PHASE_RES > LUT_ADDRS)
    else $error("PHASE_RES: %d must be larger than LUT_ADDRS: %d", PHASE_RES, LUT_ADDRS);
end

wave_rom # (
    .FILENAME   ("wave_rom.mem"),
    .BIT_DEPTH  (BIT_DEPTH),
    .LUT_ADDRS  (LUT_ADDRS)
) u_WROM (
    .sys_clk    (sys_clk),
    .i_raddr    (pa_phase_reg[PHASE_RES-1:PHASE_RES-LUT_ADDRS]),
    .o_rdata    (o_pcm)
);

endmodule
