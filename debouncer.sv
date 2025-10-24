// debouncer.sv

`default_nettype none

module debouncer # (
    parameter int NUM_SIG       = 1,            // number of signals to debounce
    parameter int CLK_FREQ      = 100_000_000,  // system clock frequency
    parameter int DEBOUNCE_MS   = 10            // debounce window in ms
) (
    input   logic                   sys_clk,
    input   logic                   sys_rstn,

    input   logic   [NUM_SIG-1:0]   i_sig,
    output  logic   [NUM_SIG-1:0]   o_db_sig
);


// Synchronizer
(* ASYNC_REG = "TRUE" *) logic [NUM_SIG-1:0]   sig_in = 0;
(* ASYNC_REG = "TRUE" *) logic [NUM_SIG-1:0]   sig_sync = 0;

always_ff @(posedge sys_clk) begin
    sig_in <= i_sig;
    sig_sync <= sig_in;

    if (!sys_rstn) begin
        sig_in <= 0;
        sig_sync <= 0;
    end
end

// Debounce Counter
localparam int CntLimit = (CLK_FREQ * DEBOUNCE_MS) / 1000;
localparam int CntWidth = $clog2(CntLimit + 1);
logic [CntWidth-1:0]    cnt[NUM_SIG] = {default: '0};

logic [NUM_SIG-1:0]     cnt_rst;
logic [NUM_SIG-1:0]     db_sig = 0;
logic [NUM_SIG-1:0]     sig_idle = 0;
always_comb begin
    for (int i = 0; i < NUM_SIG; i++) begin
        cnt_rst[i] = cnt[i] >= CntLimit - 1;
        sig_idle[i] = db_sig[i] == sig_sync[i];
    end
end

always_ff @(posedge sys_clk) begin
    for (int i = 0; i < NUM_SIG; i++) begin
        if (sig_idle[i]) begin
            cnt[i] <= 0;
        end else begin
            if (cnt_rst[i]) begin
                cnt[i] <= 0;
                db_sig[i] <= sig_sync[i];
            end else begin
                cnt[i] <= cnt[i] + 1;
            end
        end
        
        if (!sys_rstn) begin
            cnt[i] <= 0;
        end
    end
end

assign o_db_sig = db_sig;

endmodule
