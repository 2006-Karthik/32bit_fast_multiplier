`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.07.2026 14:49:15
// Design Name: 
// Module Name: CLA16
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module CLA16(
input [15:0] A,
input [15:0] B,
input Cin,
output [15:0] S,
output Cout
);

    wire [3:0] P_group;
    wire [3:0] G_group;
    wire [3:1] C_group;
    wire P_out_top, G_out_top;


    // Instantiate 4 CLA4 blocks
    CLA4 cla0 (
        .A(A[3:0]), .B(B[3:0]), .Cin(Cin),
        .Sum(S[3:0]), .Pout(P_group[0]), .Gout(G_group[0])
    );
    CLA4 cla1 (
        .A(A[7:4]), .B(B[7:4]), .Cin(C_group[1]),
        .Sum(S[7:4]), .Pout(P_group[1]), .Gout(G_group[1])
    );
    CLA4 cla2 (
        .A(A[11:8]), .B(B[11:8]), .Cin(C_group[2]),
        .Sum(S[11:8]), .Pout(P_group[2]), .Gout(G_group[2])
    );
    CLA4 cla3 (
        .A(A[15:12]), .B(B[15:12]), .Cin(C_group[3]),
        .Sum(S[15:12]), .Pout(P_group[3]), .Gout(G_group[3])
    );
    // Instantiate top-level Lookahead Carry Unit
    LCU4 lcu_top (
        .P(P_group),
        .G(G_group),
        .Cin(Cin),
        .C(C_group),
        .Pout(P_out_top),
        .Gout(G_out_top)
    );
    // Final carry out

 assign Cout = G_out_top | (P_out_top & Cin);

endmodule


module CLA32(
    input [31:0] A,
    input [31:0] B,
    input Cin,
    output [31:0] S,
    output Cout
);

    wire c16;

    CLA16 cla_low (
        .A(A[15:0]),
        .B(B[15:0]),
        .Cin(Cin),
        .S(S[15:0]),
        .Cout(c16)
    );

    CLA16 cla_high (
        .A(A[31:16]),
        .B(B[31:16]),
        .Cin(c16),
        .S(S[31:16]),
        .Cout(Cout)
    );

endmodule


