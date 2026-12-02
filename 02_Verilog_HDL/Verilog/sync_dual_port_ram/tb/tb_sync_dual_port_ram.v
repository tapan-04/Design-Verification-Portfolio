module tb_sync_dual_port_ram;
    reg clk, we, re;
    reg [3:0] wr_addr, rd_addr;
    reg [7:0] din;
    wire [7:0] dout;

    sync_dual_port_ram uut (clk, we, re, wr_addr, rd_addr, din, dout);

    initial begin
        clk = 0;
        repeat (16) #5 clk = ~clk;
    end

    initial begin
        $monitor("Time=%0t | we=%b wr_addr=%d din=%h | re=%b rd_addr=%d dout=%h",
                 $time, we, wr_addr, din, re, rd_addr, dout);
        we = 0; re = 0; wr_addr = 0; rd_addr = 0; din = 0; #10;

        we = 1; wr_addr = 4'd2; din = 8'hA5; #10;
        wr_addr = 4'd5; din = 8'h3C; #10;
        we = 0;

        re = 1; rd_addr = 4'd2; #10;
        rd_addr = 4'd5; #10;
        $finish;
    end
endmodule