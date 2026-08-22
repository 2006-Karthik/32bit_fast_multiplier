module pp_reduction #(parameter M=64)(
    input logic [M-1:0] pp[0:15],
    output [M-1:0] final_sum,
    output [M-1:0] final_carry
);

logic [M-1:0] s1[0:4];
logic [M-1:0] c1[0:4];

//stage 1 :16 pp
csa adder_1(.A(pp[0]),.B(pp[1]),.C(pp[2]),.sum(s1[0]),.carry(c1[0]));
csa adder_2(.A(pp[3]),.B(pp[4]),.C(pp[5]),.sum(s1[1]),.carry(c1[1]));
csa adder_3(.A(pp[6]),.B(pp[7]),.C(pp[8]),.sum(s1[2]),.carry(c1[2]));
csa adder_4(.A(pp[9]),.B(pp[10]),.C(pp[11]),.sum(s1[3]),.carry(c1[3]));
csa adder_5(.A(pp[12]),.B(pp[13]),.C(pp[14]),.sum(s1[4]),.carry(c1[4]));

// stage 2:11 pp

logic [M-1:0] s2[0:2];
logic [M-1:0] c2[0:2];

csa adder_6(.A(s1[0]),.B(c1[0]),.C(s1[1]),.sum(s2[0]),.carry(c2[0]));
csa adder_7(.A(c1[1]),.B(s1[2]),.C(c1[2]),.sum(s2[1]),.carry(c2[1]));
csa adder_8(.A(s1[3]),.B(c1[3]),.C(s1[4]),.sum(s2[2]),.carry(c2[2]));
//c1[4],pp[15] are left overs

// stage 3: 8 pp

logic [M-1:0] s3[0:1];
logic [M-1:0] c3[0:1];

csa adder_9(.A(s2[0]),.B(c2[0]),.C(s2[1]),.sum(s3[0]),.carry(c3[0]));
csa adder_10(.A(c2[1]),.B(s2[2]),.C(c2[2]),.sum(s3[1]),.carry(c3[1]));
// c1[4],pp[15] are left overs


// stage 4:6 pp

logic [M-1:0] s4[0:1];
logic [M-1:0] c4[0:1];

csa adder_11(.A(s3[0]),.B(c3[0]),.C(s3[1]),.sum(s4[0]),.carry(c4[0]));
csa adder_12(.A(c3[1]),.B(c1[4]),.C(pp[15]),.sum(s4[1]),.carry(c4[1]));

// stage 5:4 pp

logic [M-1:0] s5;
logic [M-1:0] c5;


csa adder_13(.A(s4[0]),.B(c4[0]),.C(s4[1]),.sum(s5),.carry(c5));
//c4[1] is left over

// stage 6: 3 pp

csa adder_14(.A(s5),.B(c5),.C(c4[1]),.sum(final_sum),.carry(final_carry));







endmodule