module tb_sr_latch;
    reg s, r;
    wire q, qbar;

    sr_latch uut (s, r, q, qbar);

    initial begin
        $monitor("Time=%0t | S=%b R=%b | Q=%b Qbar=%b", $time, s, r, q, qbar);
        s = 1; r = 0; #10; // Set
        s = 0; r = 0; #10; // Hold
        s = 0; r = 1; #10; // Reset
        s = 0; r = 0; #10; // Hold
        s = 1; r = 1; #10; // Invalid state
        $finish;
    end
endmodule