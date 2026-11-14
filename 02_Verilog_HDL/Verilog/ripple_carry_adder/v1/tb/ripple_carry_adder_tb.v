module ripple_carry_adder_tb();
  
  reg [3:0] a,b;
  reg cin;
  
  wire [3:0] sum;
  wire cout;
  
  ripple_carry_adder DUT(a,b,cin,sum,cout);
  
  initial begin
    
    a = 4'd13;
    b = 4'd15;
    cin = 0;

    #10;

    $display("a=%b b=%b cin=%b sum=%b cout=%b",a,b,cin,sum,cout);

    $finish;
  
  end

endmodule