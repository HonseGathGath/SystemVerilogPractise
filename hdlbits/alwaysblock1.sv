module top_module (
    input a,
    b,
    output wire out_assign,
    output reg out_alwaysblock
);
  assign out_assign = a & b;
  always_comb out_alwaysblock = a & b;
endmodule
