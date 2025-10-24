// wave_rom.sv

`default_nettype none

module wave_rom # (
    parameter string FILENAME   = "wave_rom.mem",
    parameter int BIT_DEPTH     = 16,
    parameter int LUT_ADDRS     = 8
) (
    input   logic                   sys_clk,

    input   logic   [LUT_ADDRS-1:0] i_raddr,
    output  logic   [BIT_DEPTH-1:0] o_rdata
);

logic [BIT_DEPTH-1:0] ram[2 ** LUT_ADDRS];
initial $readmemh(FILENAME, ram);

logic [BIT_DEPTH-1:0] rdata = 0;

always_ff @(posedge sys_clk) begin
    rdata <= ram[i_raddr];
end

assign o_rdata = rdata;


endmodule
