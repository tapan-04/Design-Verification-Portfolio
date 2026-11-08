
module encoder8x3_tb();

reg [7:0] d;
wire [2:0] y;
integer i;

encoder8x3 DUT(d,y);

initial
begin
    for(i=0;i<256;i=i+1)
    begin
        d=i;
        #10;
    end

    $finish;
end

initial
begin
    $monitor("d=%b y=%b",d,y);
end

endmodule