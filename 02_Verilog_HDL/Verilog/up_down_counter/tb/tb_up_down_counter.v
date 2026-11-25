module tb_up_down_counter;
    reg clk, rst, load, up_down;
    reg [3:0] data_in;
    wire [3:0] count;

    up_down_counter uut (clk, rst, load, up_down, data_in, count);

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $monitor("Time=%0t | load=%b up_down=%b | count=%d", $time, load, up_down, count);
        rst = 1; load = 0; up_down = 1; data_in = 4'd0; #10;
        rst = 0;
        load = 1; data_in = 4'd5; #10; 
        load = 0; up_down = 1; #30;    
        up_down = 0; #30;              
        $finish;
    end
endmodule