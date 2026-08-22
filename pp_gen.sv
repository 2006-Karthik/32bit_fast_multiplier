module pp_gen #(parameter N=32)(
input logic signed [N-1:0] M,      //multiplicand
input logic neg,
input logic two,
input logic zero,

output logic  signed [N+1:0] pp // partial product size is N+1 because of 2*M which will shift M left by 1 bit
 );

logic signed [N+1:0] M_ext;

always @(*) begin
    pp=0;
    // if(zero)
    //   pp=0;
    // else if(two&&neg)
    //   pp=-(M<<1);
    // else if(two)
    //   pp=(M<<1);
    // else if(neg)
    //  pp=-M;
    //  else
    //  PP=M;
// M_ext={{2{M[N-1]}},M};
   M_ext=$signed({{2{M[N-1]}},M});
        if (zero)
      pp = '0;
  else begin
      pp = two ? (M_ext <<< 1) : M_ext;

      if (neg)
          pp = -pp;
  end
end

endmodule