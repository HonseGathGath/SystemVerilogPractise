module top_module (
    input [7:0] a, b, c, d,
    output [7:0] min
);
    wire [7:0] min_ab;
    wire [7:0] min_abc;
    assign min_ab = (a > b) ? b : a;
    assign min_abc = (min_ab > c) ? c : min_ab;
    assign min = (min_abc > d) ? d : min_abc;
endmodule
