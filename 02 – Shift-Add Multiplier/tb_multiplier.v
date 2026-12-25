`timescale 1ns/1ps
module tb_asm;
    reg [3:0] a, b;
    wire [7:0] p;
    integer i, j, errors;

    asm dut (p, a, b);

    initial begin
        $dumpfile("multiplier.vcd");
        $dumpvars(0, tb_asm);
        errors = 0;
        $display("A  B  | Product");
        a=4'd3; b=4'd2; #5; $display("%0d  %0d  | %0d", a,b,p);
        a=4'd5; b=4'd4; #5; $display("%0d  %0d  | %0d", a,b,p);
        a=4'd9; b=4'd7; #5; $display("%0d  %0d  | %0d", a,b,p);
        a=4'd15; b=4'd15; #5; $display("%0d %0d | %0d", a,b,p);

        for (i = 0; i < 16; i = i + 1)
            for (j = 0; j < 16; j = j + 1) begin
                a = i; b = j; #1;
                if (p !== (i * j)) errors = errors + 1;
            end
        $display("Total test cases: 256");
        $display("Errors: %0d", errors);
        if (errors == 0) $display("RESULT: PASS");
        else $display("RESULT: FAIL");
        $finish;
    end
endmodule
