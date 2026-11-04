
module mux4x1_tb();

reg [3:0] d;
reg [1:0] s;
wire y;

integer i;

mux4x1 DUT(.d(d),.s(s),.y(y));

initial
begin
    d=4'b1010;

    for(i=0;i<4;i=i+1)
    begin
        s=i;
        #10;
    end

    $finish;
end

initial
begin
    $monitor("Time=%0t d=%b s=%b y=%b",$time,d,s,y);
end

endmodule