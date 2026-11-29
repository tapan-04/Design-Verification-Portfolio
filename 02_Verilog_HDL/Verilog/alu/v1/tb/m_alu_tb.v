`timescale 1ns/1ps

module alu_tb;
  
  reg [3:0] A;
  reg [3:0] B;
  reg [2:0] sel;
  
  wire [4:0] result;
  
  m_alu dut(.A(A),.B(B),.sel(sel),.result(result));
  
  task alu_test;
    
    input [3:0] a_in;
    input [3:0] b_in;
    input [2:0] sel_in;
    input [4:0] expected;
    
    begin
      
      A = a_in;
      B = b_in;
      sel = sel_in;
      #10;
      
      if(result === expected) begin
        
        $display("Passed: A=%b B=%b sel=%b result=%b",A,B,sel,result);
      end
      
      else begin
        $display("Failed: A=%b B=%b sel=%b result=%b expected=%b",A,B,sel,result,expected);
        end

    end

endtask
  
  initial begin

    $display("Testing ALU");
    
    alu_test(4'b0101, 4'b0011, 3'b000, 5'b01000);
    alu_test(4'b1000, 4'b0011, 3'b001, 5'b00101);
    alu_test(4'b1100, 4'b1010, 3'b010, 5'b01000);
    alu_test(4'b1100, 4'b1010, 3'b011, 5'b01110);
    alu_test(4'b1100, 4'b1010, 3'b100, 5'b00110);
    alu_test(4'b1010, 4'b0000, 3'b101, 5'b00101);
    alu_test(4'b0101, 4'b0011, 3'b110, 5'b00000);
    
    $display("Test Completed");
    $finish;
  end

endmodule
