module full_adder_tb();
  
  reg a,b,cin;
  wire sum,cout;

  integer i;
  
  full_adder DUT(.a(a),.b(b),.cin(cin),.sum(sum),.cout(cout));
  
  initial begin
    for (i=0; i<8; i=i+1)
      begin
        {a,b,cin} = i;
        #10;
      end
  end
  
  initial
    begin
      $monitor("Time=%0t a=%b b=%b cin=%b sum=%b cout=%b", $time,a,b,cin,sum,cout);
    end
  
  initial #100 $finish;
  
endmodule