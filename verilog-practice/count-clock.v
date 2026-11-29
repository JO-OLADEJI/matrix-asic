// https://hdlbits.01xz.net/wiki/Count_clock
//
// Create a set of counters suitable for use as a 12-hour clock (with am/pm indicator). Your counters are clocked by a fast-running clk, with
// a pulse on ena whenever your clock should increment (i.e., once per second).
//
// reset resets the clock to 12:00 AM. pm is 0 for AM and 1 for PM. hh, mm, and ss are two BCD (Binary-Coded Decimal) digits each for
// hours (01-12), minutes (00-59), and seconds (00-59). Reset has higher priority than enable, and can occur even when not enabled.
//
// The following timing diagram shows the rollover behaviour from 11:59:59 AM to 12:00:00 PM and the synchronous reset and enable behaviour.

module top_module(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output [7:0] hh,  // hours (01-12) BCD
    output [7:0] mm,  // minutes (00-59) BCD
    output [7:0] ss); // seconds (00-59) BCD

    wire ena_ss_msb, ena_ss_lsb;
    wire ena_mm_msb, ena_mm_lsb;
    wire ena_hh_msb, ena_hh_lsb;
    wire time_wrap;

    wire [3:0]
        bcd_one,
        bcd_five,
        bcd_nine;
    wire [7:0] temp_hour;

    assign bcd_one = 4'd1;
    assign bcd_five = 4'd5;
    assign bcd_nine = 4'd9;

    assign ena_ss_lsb = ena;
    assign ena_ss_msb = ena_ss_lsb & ss[3:0] == bcd_nine;
    assign ena_mm_lsb = ena_ss_msb & ss[7:4] == bcd_five;
    assign ena_mm_msb = ena_mm_lsb & mm[3:0] == bcd_nine;
    assign ena_hh_lsb = ena_mm_msb & mm[7:4] == bcd_five;
    assign ena_hh_msb = ena_hh_lsb & temp_hour[3:0] == bcd_nine;


    // Temp hour            Display Hours
    // 00                   12
    // 01                   01
    // 02                   02
    // 03                   03
    // 04                   04
    // 05                   05
    // 06                   06
    // 07                   07
    // 08                   08
    // 09                   09
    // 10                   10
    // 11                   11
    assign hh = &(~temp_hour[7:0]) ? { 4'd1, 4'd2 } : temp_hour;

    // assign pm = reset ? 1'b0 : pm ^ time_wrap;
    assign time_wrap = ena_hh_lsb & (temp_hour[7:4] == bcd_one) & (temp_hour[3:0] == bcd_one);

    always @(posedge clk) begin
        if (reset)
            pm <= 1'b0;
        else if (time_wrap)
            pm <= ~pm;
    end

    // SECONDS
    bcd_counter seconds0 (
	.clk   (clk),
	.reset (reset | time_wrap),
	.enable(ena_ss_lsb),
	.height(bcd_nine),
	.out   (ss[3:0])
    );

    bcd_counter seconds1 (
	.clk   (clk),
	.reset (reset | time_wrap),
	.enable(ena_ss_msb),
	.height(bcd_five),
	.out   (ss[7:4])
    );

    // MINUTES
    bcd_counter minutes0 (
	.clk   (clk),
	.reset (reset | time_wrap),
	.enable(ena_mm_lsb),
	.height(bcd_nine),
	.out   (mm[3:0])
    );

    bcd_counter minutes1 (
	.clk   (clk),
	.reset (reset | time_wrap),
	.enable(ena_mm_msb),
	.height(bcd_five),
	.out   (mm[7:4])
    );

    // HOURS
    bcd_counter hours0 (
	.clk   (clk),
	.reset (reset | time_wrap),
	.enable(ena_hh_lsb),
	.height(bcd_nine),
	.out   (temp_hour[3:0])
    );

    bcd_counter hours1 (
	.clk   (clk),
	.reset (reset | time_wrap),
	.enable(ena_hh_msb),
	.height(bcd_one),
	.out   (temp_hour[7:4])
    );

endmodule

module bcd_counter(
	input clk,
    input reset,
    input enable,
    input [3:0] height,
    output reg [3:0] out
);

    always @(posedge clk) begin
        if (reset | (out == height & enable))
            out <= 4'b0;
        else if (enable)
            out <= out + 4'b1;
    end

endmodule
