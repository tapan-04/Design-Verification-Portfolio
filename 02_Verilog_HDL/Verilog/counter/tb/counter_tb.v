module tb;

reg clk, rst;
wire [1:0] count;

counter dut(clk, rst, count);

always #5 clk = ~clk;

task reset;
begin
    rst = 1;
    #10;
    rst = 0;
end
endtask

task display;
begin
    repeat(16) begin
        @(posedge clk);
        #1;
        $display("Count = %d", count);
    end
end
endtask

initial begin
    clk = 0;
    rst = 0;

    reset;
    display;

    $finish;
end
endmodule