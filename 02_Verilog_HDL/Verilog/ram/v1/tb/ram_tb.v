module tb;

reg clk, we;
reg [3:0] waddr, raddr;
reg [7:0] wdata;
wire [7:0] rdata;

ram dut(clk, we, waddr, wdata, raddr, rdata);

always #5 clk = ~clk;

task even_to_odd;
integer i;
begin
    for(i=1; i<16; i=i+2) begin
        @(negedge clk);
        we = 1;
        waddr = i;
        wdata = 8'd20;
    end
end
endtask

task odd_to_even;
integer i;
begin
    for(i=0; i<16; i=i+2) begin
        @(negedge clk);
        we = 1;
        waddr = i;
        wdata = 8'd21;
    end
end
endtask

initial begin
   $monitor("t=%0t we=%b waddr=%0d wdata=%0d raddr=%0d rdata=%0d",$time, we, waddr, wdata, raddr, rdata);
    clk = 0;
    we = 0;
    waddr = 0;
    wdata = 0;
    raddr = 0;

    even_to_odd;
    odd_to_even;

    @(negedge clk);
    we = 0;
  
   @(negedge clk) raddr = 1;
   @(negedge clk);
   #1 $display("addr 1 = %0d (expect 20)", rdata);

   @(negedge clk) raddr = 2;
   @(negedge clk);
   #1 $display("addr 2 = %0d (expect 21)", rdata);

    $finish;
end

endmodule