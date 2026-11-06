module decoder2to4_tb();

  reg a,b;
  wire [3:0] y;

  integer i;

  decoder2to4 DUT(.a(a),.b(b),.y(y));

  initial begin

    for(i=0; i<4; i=i+1)
      begin
        {a,b} = i;
        #10;
      end
  end

  initial

    $monitor("a=%b, b=%b, y=%b",a,b,y);

  initial #50 $finish;

endmodule