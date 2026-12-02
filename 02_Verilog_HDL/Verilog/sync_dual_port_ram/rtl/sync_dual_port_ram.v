module sync_dual_port_ram (
    input clk, we, re,
    input [3:0] wr_addr, rd_addr, 
    input [7:0] din,
    output reg [7:0] dout
);
    reg [7:0] mem [0:15]; 

    always @(posedge clk) begin
        if (we)
            mem[wr_addr] <= din;    
        if (re)
            dout <= mem[rd_addr];   
    end
endmodule