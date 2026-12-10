module top_module(
    input [99:0] in,
    output [99:0] out
    );

    integer i;

    //we can use $bits(out) to get 100 insane
    always_comb begin
        for(i = 0; i < 100; i++)
            out[i] = in[99 - i];
    end
endmodule
