module jk_ff (
    input clk, rst, j, k,
    output reg q
);
    // Define states as parameters
    parameter HOLD   = 2'b00,
              RESET  = 2'b01,
              SET    = 2'b10,
              TOGGLE = 2'b11;

    always @(posedge clk) begin
        if (rst)
            q <= 1'b0;
        else begin
            case ({j, k})
                HOLD:   q <= q;
                RESET:  q <= 1'b0;
                SET:    q <= 1'b1;
                TOGGLE: q <= ~q;
            endcase
        end
    end
endmodule