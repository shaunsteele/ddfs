// top_sine_1khz.sv

`default_nettype none

module top_sine_1khz # (
    parameter int CLK_FREQ      = 100,  // system clock frequency in MHz
    parameter string FILENAME   = "sin_lut.mem",
    parameter int PHASE_RES     = 30,   // phase accumulator resolution
    parameter int BIT_DEPTH     = 16,   // output PCM signal bit depth
    parameter int LUT_ADDRS     = 8,    // LUT ROM sizing
    parameter int FREQ_OUT      = 1000  // sine wave frequency
)(
    input   logic                   sys_clk,
    input   logic                   sys_rstn,

    // general I/O
    input   logic                   i_btn_en,
    output  logic                   o_signal_dbg_led,

    // 
);

logic btn_en;
debouncer # (
    .NUM_SIG        (1),
    .CLK_FREQ       (CLK_FREQ),
    .DEBOUNCE_MS    (10)
) u_BTN (
    .sys_clk    (sys_clk),
    .sys_rstn   (sys_rstn),
    .i_sig      (i_btn_en),
    .o_db_sig   (btn_en)
);

assign o_signal_dbg_led = btn_en;

localparam real                 MinPhaseDelta   = CLK_FREQ / (2 ** PHASE_RES);
localparam bit  [PHASE_RES-1:0] FreqCtrlWord    = FREQ_OUT * MinPhaseDelta;

ddfs_core # (
    .FILENAME   (FILENAME),
    .PHASE_RES  (PHASE_RES),
    .BIT_DEPTH  (BIT_DEPTH),
    .LUT_ADDRS  (LUT_ADDRS)
) u_DC (
    .sys_clk        (sys_clk),
    .sys_rstn       (sys_rstn),
    .i_en           (btn_en),
    .i_freq_ctrl    (FreqCtrlWord),
    .o_pcm          ()
);

// I2S
// Codec configuration

endmodule
