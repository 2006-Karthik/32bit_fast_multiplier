module csa #(parameter W=64)(
input logic [W-1:0] A,
input logic [W-1:0] B,
input logic [W-1:0] C,

output logic [W-1:0] sum,
output logic [W-1:0] carry

);
assign sum=A^B^C;
assign carry=((A&B)|(B&C)|(A&C))<<1;
endmodule