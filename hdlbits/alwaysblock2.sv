module top_module (
    input clk,
    a,
    b,
    output wire out_assign,
    output reg out_always_comb,
    out_always_ff
);
  assign out_assign = a ^ b;
  always_comb out_always_comb = a ^ b;
  always_ff @(posedge clk) begin
    out_always_ff <= a ^ b;
  end
endmodule
