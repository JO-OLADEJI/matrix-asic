// https://hdlbits.01xz.net/wiki/Exams/2014_q4b
//
// Write a top-level Verilog module (named top_module) for the shift register, assuming that n = 4. Instantiate four copies of your MUXDFF subcircuit in your top-level module. Assume that you are going to implement the circuit on the DE2 board.
//
// - Connect the R inputs to the SW switches,
// - clk to KEY[0],
// - E to KEY[1],
// - L to KEY[2], and
// - w to KEY[3].
// - Connect the outputs to the red lights LEDR[3:0].

module top_module (
    input [3:0] SW,
    input [3:0] KEY,
    output [3:0] LEDR
); //

    MUXDFF md0 (
    	.clk(KEY[0]),
    	.w  (KEY[3]),
    	.R  (SW[3]),
    	.E  (KEY[1]),
    	.L  (KEY[2]),
    	.Q  (LEDR[3])
    );

    MUXDFF md1 (
    	.clk(KEY[0]),
    	.w  (LEDR[3]),
    	.R  (SW[2]),
    	.E  (KEY[1]),
    	.L  (KEY[2]),
    	.Q  (LEDR[2])
    );

    MUXDFF md2 (
    	.clk(KEY[0]),
    	.w  (LEDR[2]),
    	.R  (SW[1]),
    	.E  (KEY[1]),
    	.L  (KEY[2]),
    	.Q  (LEDR[1])
    );

    MUXDFF md3 (
    	.clk(KEY[0]),
    	.w  (LEDR[1]),
    	.R  (SW[0]),
    	.E  (KEY[1]),
    	.L  (KEY[2]),
    	.Q  (LEDR[0])
    );

endmodule

module MUXDFF (
    input clk,
    input w, R, E, L,
    output Q
);

    wire a, b;

    assign a = E ? w : Q;
    assign b = L ? R : a;

    flip_flop ff (
	.clk(clk),
	.d  (b),
	.q  (Q)
    );

endmodule

module flip_flop (
    input clk, d,
    output reg q
);
    always @(posedge clk) begin
        q <= d;
    end
endmodule
