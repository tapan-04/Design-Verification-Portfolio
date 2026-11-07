
module decoder_tb;

reg [2:0] a;
wire [7:0] y;

decoder3to8 dut(
    .a(a),
    .y(y)
);

integer i;

initial begin

    $monitor("Time=%0t | a=%b | y=%b", $time, a, y);

    for(i=0; i<8; i=i+1) begin
        a = i;
        #10;
    end

    $finish;

end

endmodule