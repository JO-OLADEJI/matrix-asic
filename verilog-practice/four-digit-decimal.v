// https://hdlbits.01xz.net/wiki/Countbcd
//
// Build a 4-digit BCD (binary-coded decimal) counter. Each decimal digit is encoded using 4 bits: q[3:0] is the ones digit, q[7:4] is the tens digit, etc.
// For digits [3:1], also output an enable signal indicating when each of the upper three digits should be incremented.

// You may want to instantiate or modify some one-digit decade counters.

module top_module (
    input clk,
    input reset,   // Synchronous active-high reset
    output reg [3:1] ena,
    output reg [15:0] q);

    wire [3:0] enable_digit_change;

    assign ena = enable_digit_change[3:1];

    assign enable_digit_change[0] = 1'b1;
    assign enable_digit_change[1] = q[3:0] == 9;
    assign enable_digit_change[2] = q[7:4] == 9 & q[3:0] == 9;
    assign enable_digit_change[3] = q[11:8] == 9 & q[7:4] == 9 & q[3:0] == 9;

    bcd_counter counter0(
        .clk(clk),
        .reset(reset),
        .enable(enable_digit_change[0]),
        .out(q[3:0])
    );

    bcd_counter counter1(
        .clk(clk),
        .reset(reset),
        .enable(enable_digit_change[1]),
        .out(q[7:4])
    );

    bcd_counter counter2(
        .clk(clk),
        .reset(reset),
        .enable(enable_digit_change[2]),
        .out(q[11:8])
    );

    bcd_counter counter3(
        .clk(clk),
        .reset(reset),
        .enable(enable_digit_change[3]),
        .out(q[15:12])
    );
endmodule

module bcd_counter(
	input clk,
    input reset,
    input enable,
    output reg [3:0] out
);

    always @(posedge clk) begin
        if (reset | (out == 4'd9 & enable))
            out <= 4'b0;
        else if (enable)
            out <= out + 4'b1;
        else
            out <= out;
    end

endmodule
