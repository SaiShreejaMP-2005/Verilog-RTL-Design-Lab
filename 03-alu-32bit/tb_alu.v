`timescale 1ns/1ps
module tb_alu;
    reg [31:0] a, b;
    reg [2:0] sel;
    wire [31:0] y;
    alu dut (a, b, sel, y);

    task show;
        input [2:0] operation;
        begin
            sel = operation;
            #5;
            $display("%b | %h", sel, y);
        end
    endtask

    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, tb_alu);
        a = 32'd20; b = 32'd5;
        $display("SEL  | RESULT (hex)");
        show(3'b000);
        show(3'b001);
        show(3'b010);
        show(3'b011);
        show(3'b100);
        show(3'b101);
        show(3'b110);
        show(3'b111);
        $finish;
    end
endmodule
