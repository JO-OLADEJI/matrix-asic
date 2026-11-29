module playground (
    input clk,
    input x,
    output z
);

    wire a, b, c;
    wire [1:0] q0, q1, q2;

    flip_flop ff_a (
	.clk  (clk),
	.d    (a),
	.Q    (q0[0]),
	.Q_inv(q0[1])
    );

    flip_flop ff_b (
	.clk  (clk),
	.d    (b),
	.Q    (q1[0]),
	.Q_inv(q1[1])
    );

    flip_flop ff_c (
	.clk  (clk),
	.d    (c),
	.Q    (q2[0]),
	.Q_inv(q2[1])
    );

    assign a = x ^ q0[0];
    assign b = x & q1[1];
    assign c = x | q2[1];

    assign z = ~(q0[0] | q1[0] | q2[0]);

endmodule

module flip_flop(
    input clk, d,
    output reg Q, Q_inv
);
    initial Q = 1'b0;
    assign Q_inv = ~Q;

    always @(posedge clk) begin
        Q <= d;
    end

endmodule
