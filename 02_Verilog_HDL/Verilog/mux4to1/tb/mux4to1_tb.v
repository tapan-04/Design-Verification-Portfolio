module mux4to1_tb();

  reg a,b,c,d,s0,s1;
  wire y;

  integer i;

  mux4to1 DUT(.a(a),.b(b),.c(c),.d(d),.s0(s0),.s1(s1),.y(y));

  initial begin

    for(i=0; i<64; i=i+1)
      begin
        {a,b,c,d,s1,s0} = i;
        #10;
      end
  end

  initial

    $monitor("a=%b, b=%b, c=%b, d=%b, s1=%b, s0=%b, y=%b",a,b,c,d,s1,s0,y);

  initial #640 $finish;

endmodule