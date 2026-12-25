// MOD-N counter transcribed from VLSI Record.pdf, PDF pages 40-44.
module counter_mod_n #(
    parameter MODULUS = 10,
    parameter WIDTH = 4
) (
    input clk,
    input rst,
    output reg [WIDTH-1:0] count
);
    always @(posedge clk) begin
        if (rst)
            count <= {WIDTH{1'b0}};
        else if (count == MODULUS-1)
            count <= {WIDTH{1'b0}};
        else
            count <= count + 1'b1;
    end
endmodule
