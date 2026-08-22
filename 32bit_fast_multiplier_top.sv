`timescale 1ns / 1ps

module fast_multiplier_32bit (
    input  logic signed [31:0] A,  // Multiplicand (M)
    input  logic signed [31:0] B,  // Multiplier (Q)
    output logic signed [63:0] product
);

  
    wire [32:0] B_padded = {B, 1'b0};

    logic neg[15:0];
    logic zero[15:0];
    logic two[15:0];

    genvar i;
    generate
        for (i = 0; i < 16; i = i + 1) begin : gen_booth_encoders
            booth_encoder be_inst (
                .booth_bits(B_padded[2*i+2 : 2*i]),
                .neg(neg[i]),
                .zero(zero[i]),
                .two(two[i])
            );
        end
    endgenerate

   
    logic signed [33:0] raw_pp[15:0];

    generate
        for (i = 0; i < 16; i = i + 1) begin : gen_pp_generators
            pp_gen #(.N(32)) pp_inst (
                .M(A),
                .neg(neg[i]),
                .two(two[i]),
                .zero(zero[i]),
                .pp(raw_pp[i])
            );
        end
    endgenerate

 
    logic [63:0] pp_shifted[0:15];

    generate
        for (i = 0; i < 16; i = i + 1) begin : gen_pp_alignment
            assign pp_shifted[i] = { {(30 - 2*i){raw_pp[i][33]}}, raw_pp[i], {2*i{1'b0}} };
        end
    endgenerate

    logic [63:0] final_sum;
    logic [63:0] final_carry;

    pp_reduction #(.M(64)) wallace_tree (
        .pp(pp_shifted),
        .final_sum(final_sum),
        .final_carry(final_carry)
    );

    wire c32;

    // Lower 32 bits addition
    CLA32 cla_lower (
        .A(final_sum[31:0]),
        .B(final_carry[31:0]),
        .Cin(1'b0),
        .S(product[31:0]),
        .Cout(c32)
    );

    // Upper 32 bits addition with carry-in from lower 32 bits
    CLA32 cla_upper (
        .A(final_sum[63:32]),
        .B(final_carry[63:32]),
        .Cin(c32),
        .S(product[63:32]),
        .Cout()
    );

endmodule
