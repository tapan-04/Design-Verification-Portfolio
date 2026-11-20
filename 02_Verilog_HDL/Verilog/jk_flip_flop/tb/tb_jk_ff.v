module tb_jk_ff;
    reg clk, rst, j, k;
    wire q;

    jk_ff uut (clk, rst, j, k, q);

    // Clock generation (10ns period)
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $monitor("Time=%0t | rst=%b J=%b K=%b | Q=%b", $time, rst, j, k, q);
        rst = 1; j = 0; k = 0; #10;
        rst = 0;
        j = 1; k = 0; #10; // SET
        j = 0; k = 0; #10; // HOLD
        j = 1; k = 1; #10; // TOGGLE
        j = 0; k = 1; #10; // RESET
        $finish;
    end
endmodule