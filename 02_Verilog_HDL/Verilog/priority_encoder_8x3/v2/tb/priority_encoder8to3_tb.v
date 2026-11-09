
module priority_encoder_tb;

reg [7:0] d;
wire [2:0] y;

priority_encoder8to3 dut(
    .d(d),
    .y(y)
);

initial begin

    $monitor("Time=%0t | d=%b | y=%b", $time, d, y);

    d = 8'b00000001; #10;
    d = 8'b00000010; #10;
    d = 8'b00000100; #10;
    d = 8'b00001000; #10;
    d = 8'b00010000; #10;
    d = 8'b00100000; #10;
    d = 8'b01000000; #10;
    d = 8'b10000000; #10;

    // Multiple inputs HIGH
    d = 8'b10001010; #10;
    d = 8'b01100101; #10;

    // No input HIGH
    d = 8'b00000000; #10;

    $finish;

end

endmodule