module pp_gen #(parameter N=32)(
input logic signed [N-1:0] M,      //multiplicand
input logic neg,
input logic two,
input logic zero,

output logic  signed [N:0] pp // partial product size is N+1 because of 2*M which will shift M left by 1 bit
 );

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

   if(!zero)
      pp=(two)?(M<<1):M;

      if(neg)
      pp=-pp;
  
end


endmodule