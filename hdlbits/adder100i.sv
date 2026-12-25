module full_adder (
    input  a, b, cin,
    output sum, cout
);
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

module top_module (
    input  [99:0] a, b,
    input         cin,
    output [99:0] cout,
    output [99:0] sum
);
    genvar i;
    generate
        for (i = 0; i < 100; i = i + 1) begin : fa
            if (i == 0) begin
                full_adder u (.a(a[0]), .b(b[0]), .cin(cin),
                              .sum(sum[0]), .cout(cout[0]));
            end else begin
                full_adder u (.a(a[i]), .b(b[i]), .cin(cout[i-1]),
                              .sum(sum[i]), .cout(cout[i]));
            end
        end
    endgenerate
endmodule
