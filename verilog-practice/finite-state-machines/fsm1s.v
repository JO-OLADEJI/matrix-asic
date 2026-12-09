// https://hdlbits.01xz.net/wiki/Fsm1s

// prev | in | next
// A    | 0  | B
// A    | 1  | A
// B    | 0  | A
// B    | 1  | B

module top_module(
    input clk,
    input reset,
    input in,
    output reg out
);

    parameter A = 1'b0, B = 1'b1;

    reg state, next_state;

    always @(*) begin
        if (state == A)
            next_state = in ? A : B;
        else if (state == B)
            next_state = in ? B : A;
    end

    always @(posedge clk) begin
        if (reset)
            state = B;
        else
            state = next_state;

        out <= (state == B);
    end

endmodule
