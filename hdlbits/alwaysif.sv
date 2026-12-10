module top_module (
    input a,
    b,
    sel_b1,
    sel_b2,
    output wire out_assign,
    output reg out_always
);
  wire [1:0] sel;
  assign sel = {sel_b2, sel_b1};
  assign out_assign = (sel == 2'b11) ? b : a;
  always_comb begin
    if (sel == 2'b11) begin
      out_always = b;
    end else begin
      out_always = a;
    end
  end
endmodule
