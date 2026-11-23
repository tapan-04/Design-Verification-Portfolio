module tb_up_counter_4bit;
    reg clk, rst, load;
    reg [3:0] data_in;
    wire [3:0] count;

    up_counter_4bit uut (clk, rst, load, data_in, count);

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $monitor("Time=%0t | rst=%b load=%b data=%d | count=%d", $time, rst, load, data_in, count);
        rst = 1; load = 0; data_in = 4'd0; #10;
        rst = 0; #30;                      
        load = 1; data_in = 4'd10; #10;    
        load = 0; #30;
        $finish;               
    end
endmodule