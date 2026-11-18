module tb_t_ff;
    reg clk, rst, t;
    wire q;

    t_ff uut (clk, rst, t, q);

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $monitor("Time=%0t | rst=%b T=%b | Q=%b", $time, rst, t, q);
        rst = 1; t = 0; #10;
        rst = 0;
        t = 1; #20; // Toggles twice
        t = 0; #20; // Holds value
        $finish;
    end
endmodule