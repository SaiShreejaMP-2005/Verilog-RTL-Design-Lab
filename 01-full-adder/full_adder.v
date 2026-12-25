module fa (S, Cout, a, b, Cin);
    input a, b, Cin;
    output S, Cout;

    assign S    = a ^ b ^ Cin;
    assign Cout = (a & b) | (b & Cin) | (a & Cin);
endmodule

module rca (S, Cout, a, b, Cin);
    input [3:0] a, b;
    input Cin;
    output [3:0] S;
    output Cout;

    wire c1, c2, c3;

    fa FA0 (S[0], c1, a[0], b[0], Cin);
    fa FA1 (S[1], c2, a[1], b[1], c1);
    fa FA2 (S[2], c3, a[2], b[2], c2);
    fa FA3 (S[3], Cout, a[3], b[3], c3);
endmodule
