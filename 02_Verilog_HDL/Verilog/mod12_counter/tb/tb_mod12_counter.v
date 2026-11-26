module tb_mod12_counter;
    reg clk, rst, load;
    reg [3:0] data_in;
    wire [3:0] count;

    mod12_counter uut (clk, rst, load, data_in, count);

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $monitor("Time=%0t | rst=%b load=%b | count=%d", $time, rst, load, count);
        rst = 1; load = 0; data_in = 4'd0; #10;
        rst = 0;
        load = 1; data_in = 4'd9; #10; 
        load = 0; #40;                 
        $finish;
    end
endmodule