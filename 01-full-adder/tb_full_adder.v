`timescale 1ns/1ps
module tb_rca;
    reg [3:0] a, b;
    reg Cin;
    wire [3:0] S;
    wire Cout;
    integer i, j, k;
    reg [4:0] expected;
    integer errors;

    rca dut (S, Cout, a, b, Cin);

    initial begin
        $dumpfile("full_adder.vcd");
        $dumpvars(0, tb_rca);
        errors = 0;
        $display("A    B    Cin | Cout Sum");
        for (i = 0; i < 16; i = i + 1)
            for (j = 0; j < 16; j = j + 1)
                for (k = 0; k < 2; k = k + 1) begin
                    a = i; b = j; Cin = k;
                    expected = i + j + k;
                    #5;
                    if ({Cout, S} !== expected)
                        errors = errors + 1;
                end
        $display("Total test cases: 512");
        $display("Errors: %0d", errors);
        if (errors == 0) $display("RESULT: PASS");
        else $display("RESULT: FAIL");
        $finish;
    end
endmodule
