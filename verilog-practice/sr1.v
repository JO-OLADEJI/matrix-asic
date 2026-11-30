// https://hdlbits.01xz.net/wiki/Exams/m2014_q4k

module top_module (
    input clk,
    input resetn,   // synchronous reset
    input in,
    output out);

    wire a, b, c;

    sub_module sm0 (
    	.clk  (clk),
    	.d    (in),
    	.reset(resetn),
    	.q    (a)
    );

    sub_module sm1 (
    	.clk  (clk),
    	.d    (a),
    	.reset(resetn),
    	.q    (b)
    );

    sub_module sm2 (
    	.clk  (clk),
    	.d    (b),
    	.reset(resetn),
    	.q    (c)
    );

    sub_module sm3 (
    	.clk  (clk),
    	.d    (c),
    	.reset(resetn),
    	.q    (out)
    );

endmodule

module sub_module (
    input clk,
    input d,
    input reset,
    output reg q
);

    always @(posedge clk) begin
        if (~reset) q <= 1'b0;
        else q <= d;
    end
endmodule
