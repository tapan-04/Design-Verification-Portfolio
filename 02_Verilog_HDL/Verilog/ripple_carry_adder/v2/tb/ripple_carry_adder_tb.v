
module ripple_carry_adder_tb();

reg [3:0] a,b;
reg cin;

wire [3:0] sum;
wire cout;

integer i,j,k;

ripple_carry_adder DUT(.a(a),.b(b),.cin(cin),.sum(sum),.cout(cout));

initial
begin
    for(i=0;i<16;i=i+1)
    begin
        for(j=0;j<16;j=j+1)
        begin
            for(k=0;k<2;k=k+1)
            begin
                a=i;
                b=j;
                cin=k;
                #10;
            end
        end
    end

    $finish;
end

initial
begin
    $monitor("a=%b b=%b cin=%b sum=%b cout=%b",
              a,b,cin,sum,cout);
end

endmodule
