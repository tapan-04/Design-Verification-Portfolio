
module decoder2x4(input [1:0] s,output [3:0] en);

wire s0bar,s1bar;

not n1(s0bar,s[0]);
not n2(s1bar,s[1]);

and a1(en[0],s1bar,s0bar);
and a2(en[1],s1bar,s[0]);
and a3(en[2],s[1],s0bar);
and a4(en[3],s[1],s[0]);

endmodule


module mux4x1(input [3:0] d,input [1:0] s,output wire y);

wire [3:0] en;

decoder2x4 dec(s,en);

bufif1 b1(y,d[0],en[0]);
bufif1 b2(y,d[1],en[1]);
bufif1 b3(y,d[2],en[2]);
bufif1 b4(y,d[3],en[3]);

endmodule