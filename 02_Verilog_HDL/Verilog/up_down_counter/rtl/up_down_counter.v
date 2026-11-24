module up_down_counter (
    input clk, rst, load, up_down, 
    input [3:0] data_in,
    output reg [3:0] count
);
    always @(posedge clk) begin
        if (rst)
            count <= 4'd0;
        else if (load)
            count <= data_in;
        else if (up_down)
            count <= count + 1; 
        else
            count <= count - 1; 
    end
endmodule
