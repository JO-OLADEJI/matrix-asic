// https://hdlbits.01xz.net/wiki/Fsm2s

module top_module(
    input clk,
    input reset,    // Synchronous reset to OFF
    input j,
    input k,
    output out);

    parameter ON = 1'b1, OFF = 1'b0;
    reg state, next_state;

    always @(*) begin
        if (state == ON)
            next_state = k ? OFF : ON;
        else if (state == OFF)
            next_state = j ? ON : OFF;
    end

    always @(posedge clk) begin
        if (reset)
            state <= OFF;
        else
            state <= next_state;
    end

    assign out = state;

endmodule
