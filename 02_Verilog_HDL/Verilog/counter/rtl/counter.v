module counter (input clk,input rst,output reg [1:0] count);

reg toggle;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        count <= 0;
        toggle <= 1;
    end
    else begin
        if (toggle == 0)
            toggle <= 1;
        else begin
            toggle <= 0;
            count <= count + 1;
        end
    end
end
endmodule