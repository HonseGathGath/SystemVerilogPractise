module top_module (
    input in1, in2, in3,
    output out
);
    wire midman;
    assign midman = ~(in1 ^ in2);
    assign out = in3 ^ midman;
endmodule
