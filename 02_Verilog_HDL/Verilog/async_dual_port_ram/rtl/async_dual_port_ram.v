module async_dual_port_ram (
    input we, re,
    input [2:0] wr_addr, rd_addr, // 3 bits to address 8 locations
    input [15:0] din,
    output [15:0] dout
);
    reg [15:0] mem [0:7]; // 8x16 memory array

    always @(*) begin
        if (we)
            mem[wr_addr] = din;
    end

    assign dout = re ? mem[rd_addr] : 16'h0000;
endmodule