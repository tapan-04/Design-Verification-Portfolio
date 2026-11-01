module mux4to1(input a,b,c,d,s0,s1, output y);
  
  wire w1,w2;
  
  mux_2to1 MUX1(.a(a),.b(b),.s(s0),.y(w1));
  mux_2to1 MUX2(.a(c),.b(d),.s(s0),.y(w2));
  mux_2to1 MUX3(.a(w1),.b(w2),.s(s1),.y(y));

endmodule