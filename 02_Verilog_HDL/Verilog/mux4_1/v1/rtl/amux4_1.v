module amux4_1(input [3:0] data_in,input [1:0] sel_in,output y_out);
  
  assign y_out=(sel_in == 2'b00) ? data_in[0]:(sel_in == 2'b01) ? data_in[1]:(sel_in == 2'b10) ? data_in[2]:data_in[3];

endmodule