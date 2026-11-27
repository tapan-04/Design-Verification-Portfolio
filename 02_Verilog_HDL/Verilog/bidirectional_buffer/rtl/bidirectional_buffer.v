
module bidirectional_buffer(a, b, control);

inout a, b;
input control;

bufif1 b1(b, a, control);
bufif0 b2(a, b, control);

endmodule