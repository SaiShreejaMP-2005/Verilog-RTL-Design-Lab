// against your original page before relying on it.
module alu (a, b, sel, y);
    input [31:0] a, b;
    input [2:0] sel;
    output reg [31:0] y;

    always @(*) begin
        case (sel)
            3'b000: y = a & b;
            3'b001: y = a | b;
            3'b010: y = ~(a & b);
            3'b011: y = ~(a | b);
            3'b100: y = a + b;
            3'b101: y = a - b;
            3'b110: y = a * b;
            3'b111: y = (b != 0) ? (a / b) : 32'bx;
            default: y = 32'bx;
        endcase
    end
endmodule
