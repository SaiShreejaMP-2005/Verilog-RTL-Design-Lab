// Reset is synchronous and active-high as shown in the handwritten code.
module srff (clk, rst, sr, q);
    input clk, rst;
    input [1:0] sr;
    output reg q;

    always @(posedge clk) begin
        if (rst)
            q <= 1'b0;
        else begin
            case (sr)
                2'b00: q <= q;
                2'b01: q <= 1'b0;
                2'b10: q <= 1'b1;
                2'b11: q <= 1'bx;
                default: q <= 1'bx;
            endcase
        end
    end
endmodule
