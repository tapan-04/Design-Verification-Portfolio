// Sub-module: D Flip-Flop
module d_ff (
    input clk, rst, d,
    output reg q
);
    always @(posedge clk) begin
        if (rst) q <= 1'b0;
        else     q <= d;
    end
endmodule

// Top module: T Flip-Flop (D = T ^ Q)
module t_ff (
    input clk, rst, t,
    output q
);
    wire d_in;
    assign d_in = t ^ q; // XOR logic converts D-FF to T-FF

    d_ff dff_inst (
        .clk(clk),
        .rst(rst),
        .d(d_in),
        .q(q)
    );
endmodule