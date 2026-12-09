// https://hdlbits.01xz.net/wiki/Exams/ece241_2013_q4

module top_module (
    input clk,
    input reset,
    input [3:1] s,
    output fr3,
    output fr2,
    output fr1,
    output reg dfr
);

    reg is_increasing;
    reg [2:0] state, next_state;

    // 3-bit sensor states -> s1 | s2 | s3
    parameter
        A = 3'b000,
        B = 3'b100,
        C = 3'b110,
        D = 3'b111;

    always @(*) begin
        case (state)
            A: next_state = s[1] ? B : A;
            B: next_state = ~s[1] ? A : s[2] ? C : B;
            C: next_state = ~s[2] ? B : s[3] ? D : C;
            D: next_state = ~s[3] ? C : D;
            default: next_state = A;
        endcase
    end

    always @(posedge clk) begin
        if (reset) begin
            state <= A;
            is_increasing <= 1'b0;
        end

        else begin
            state <= next_state;


            if (next_state > state)
                is_increasing <= 1'b1;
            else if (next_state < state)
                is_increasing <= 1'b0;
        end
    end

    assign { fr3, fr2, fr1 } = ~state;
    assign dfr = ~is_increasing;

endmodule
