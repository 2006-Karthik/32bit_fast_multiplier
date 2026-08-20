module booth_encoder(
    input logic [2:0] booth_bits,
    output logic neg,
    output logic zero,
    output logic two
  
);

assign zero = ~(booth_bits[2]^booth_bits[1])&~(booth_bits[1]^booth_bits[0]);
assign neg =booth_bits[2];
assign two=(booth_bits[2]^booth_bits[1])&(booth_bits[2]^booth_bits[0]);

endmodule