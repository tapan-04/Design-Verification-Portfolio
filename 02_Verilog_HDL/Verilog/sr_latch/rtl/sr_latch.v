module sr_latch (
    input s, r,
    output q, qbar
);
    // Cross-coupled NOR gates
    nor n1 (q, r, qbar);
    nor n2 (qbar, s, q);
endmodule