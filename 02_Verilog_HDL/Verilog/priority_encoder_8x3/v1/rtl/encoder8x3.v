
module encoder8x3(input [7:0] d,output [2:0] y);

wire [6:0] n;
wire [7:0] p;

nor g1(n[0],d[7]);
nor g2(n[1],d[7],d[6]);
nor g3(n[2],d[7],d[6],d[5]);
nor g4(n[3],d[7],d[6],d[5],d[4]);
nor g5(n[4],d[7],d[6],d[5],d[4],d[3]);
nor g6(n[5],d[7],d[6],d[5],d[4],d[3],d[2]);
nor g7(n[6],d[7],d[6],d[5],d[4],d[3],d[2],d[1]);

buf b1(p[7],d[7]);

and a1(p[6],n[0],d[6]);
and a2(p[5],n[1],d[5]);
and a3(p[4],n[2],d[4]);
and a4(p[3],n[3],d[3]);
and a5(p[2],n[4],d[2]);
and a6(p[1],n[5],d[1]);
and a7(p[0],n[6],d[0]);

or o1(y[2],p[7],p[6],p[5],p[4]);
or o2(y[1],p[7],p[6],p[3],p[2]);
or o3(y[0],p[7],p[5],p[3],p[1]);

endmodule