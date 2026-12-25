// Counter RTL transcribed from VLSI Record.pdf, counter experiment, PDF pages 34-39.
module counter (clk, rst, count);
    input clk, rst;
    output reg [3:0] count;

    always @(posedge clk) begin
        if (rst)
            count <= 4'b0000;
        else
            count <= count + 1'b1;
    end
endmodule
