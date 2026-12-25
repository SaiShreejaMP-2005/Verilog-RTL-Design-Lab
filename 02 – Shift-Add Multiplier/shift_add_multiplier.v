module asm (p, a, b);
    input [3:0] a, b;
    output reg [7:0] p;
    reg [7:0] p0, p1, p2, p3;

    always @(*) begin
        p0 = 8'b0;
        p1 = 8'b0;
        p2 = 8'b0;
        p3 = 8'b0;

        if (b[0] == 1'b1) p0 = {4'b0000, a};
        if (b[1] == 1'b1) p1 = ({4'b0000, a} << 1);
        if (b[2] == 1'b1) p2 = ({4'b0000, a} << 2);
        if (b[3] == 1'b1) p3 = ({4'b0000, a} << 3);

        p = p0 + p1 + p2 + p3;
    end
endmodule
