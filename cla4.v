`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.07.2026 19:38:22
// Design Name: 
// Module Name: cla4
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


module CLA4( 
input [3:0] A,
input [3:0] B,
input Cin,
output [3:0] Sum,
output  Pout,
output  Gout
 );
 
 wire [3:1] C;
 wire [3:0] P;
 wire [3:0] G;
 
 //instantiate 4 pfa
 
 PFA pfa0(.A(A[0]),.B(B[0]),.C(Cin),.G(G[0]),.P(P[0]),.S(Sum[0]));
 PFA pfa1(.A(A[1]),.B(B[1]),.C(C[1]),.G(G[1]),.P(P[1]),.S(Sum[1])); 
 PFA pfa2(.A(A[2]),.B(B[2]),.C(C[2]),.G(G[2]),.P(P[2]),.S(Sum[2]));
 PFA pfa3(.A(A[3]),.B(B[3]),.C(C[3]),.G(G[3]),.P(P[3]),.S(Sum[3]));   
    
  //instantiate lookahead carry unit
  LCU4 lcu(.P(P),.G(G),.Cin(Cin),.C(C),.Pout(Pout),.Gout(Gout));
endmodule
