module tb_siso_right_shift;
    reg clk, rst, sin;
    wire sout;

    siso_right_shift uut (clk, rst, sin, sout);

    initial begin
        clk = 0;
        repeat (20) #5 clk = ~clk;
    end

    initial begin
        $monitor("Time=%0t | rst=%b sin=%b | sout=%b", $time, rst, sin, sout);
        rst = 1; sin = 0; #10;
        rst = 0;

        sin = 1; #10;
        sin = 0; #10;
        sin = 1; #10;
        sin = 1; #10;

        sin = 0; #40;
        $finish;
    end
endmodule