`timescale 1ns/1ps
module tb_flipflops;
    reg clk, d, rst;
    reg [1:0] sr, jk;
    wire qd, qsr, qjk;

    dff  u_d  (.clk(clk), .d(d), .q(qd));
    srff u_sr (.clk(clk), .rst(rst), .sr(sr), .q(qsr));
    jkff u_jk (.clk(clk), .rst(rst), .jk(jk), .q(qjk));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("flipflops.vcd");
        $dumpvars(0, tb_flipflops);
        clk=0; d=0; rst=1; sr=0; jk=0;
        $display("Time  D  QD  SR  QSR  JK  QJK");
        #10;
        rst=0; d=1; sr=2'b10; jk=2'b10;
        #10; $display("%0t    %b   %b   %b    %b    %b    %b",$time,d,qd,sr,qsr,jk,qjk);
        d=0; sr=2'b00; jk=2'b00;
        #10; $display("%0t    %b   %b   %b    %b    %b    %b",$time,d,qd,sr,qsr,jk,qjk);
        d=1; sr=2'b01; jk=2'b01;
        #10; $display("%0t    %b   %b   %b    %b    %b    %b",$time,d,qd,sr,qsr,jk,qjk);
        d=0; sr=2'b00; jk=2'b11;
        #10; $display("%0t    %b   %b   %b    %b    %b    %b",$time,d,qd,sr,qsr,jk,qjk);
        $finish;
    end
endmodule
