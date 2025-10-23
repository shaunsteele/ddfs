// wave_rom.sv

`default_nettype none

module wave_rom # (
    parameter int DLEN = 16,
    parameter int ALEN = 8
) (
    input var logic                 sys_clk,

    input var logic     [ALEN-1:0]  i_raddr,
    output var logic    [DLEN-1:0]  o_rdata
);

logic [DLEN-1:0] ram[2 ** ALEN]
initial $readmemh("wave_rom.mem", ram);

logic [DLEN-1:0] rdata = 0;

always_ff @(posedge sys_clk) begin
    rdata <= ram[i_raddr];
end

assign o_rdata = rdata;


endmodule
