module mux_2to1(a,b,s,y);
  
  input a,b,s;
  output y;
  
  wire w1,w2;
  
  and and1(w1,~s,a);
  and and2(w2,s,b);
  
  or or1(y,w2,w1);
  
endmodule