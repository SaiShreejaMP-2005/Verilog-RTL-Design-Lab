`timescale 1ns/1ps
module tb_counters;
    reg clk, rst;
    wire [3:0] count;
    wire [3:0] mod_count;

    counter u_counter (.clk(clk), .rst(rst), .count(count));
    counter_mod_n #(.MODULUS(10), .WIDTH(4)) u_mod_counter
        (.clk(clk), .rst(rst), .count(mod_count));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("counters.vcd");
        $dumpvars(0, tb_counters);
        clk=0; rst=1;
        $display("Time | Binary counter | MOD-10 counter");
        #10; rst=0;
        repeat (12) begin
            #10;
            $display("%0t   | %b            | %b", $time, count, mod_count);
        end
        $finish;
    end
endmodule
