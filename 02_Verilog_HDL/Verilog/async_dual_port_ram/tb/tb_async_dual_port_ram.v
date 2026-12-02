module tb_async_dual_port_ram;
    reg we, re;
    reg [2:0] wr_addr, rd_addr;
    reg [15:0] din;
    wire [15:0] dout;

    async_dual_port_ram uut (we, re, wr_addr, rd_addr, din, dout);

    initial begin
        $monitor("Time=%0t | we=%b wr_addr=%d din=%h | re=%b rd_addr=%d dout=%h",
                 $time, we, wr_addr, din, re, rd_addr, dout);
        we = 0; re = 0; wr_addr = 0; rd_addr = 0; din = 0; #10;

        we = 1; wr_addr = 3'd1; din = 16'h1234; #10;
        wr_addr = 3'd4; din = 16'hABCD; #10;
        we = 0;

        re = 1; rd_addr = 3'd1; #10;
        rd_addr = 3'd4; #10;
        $finish;
    end
endmodule