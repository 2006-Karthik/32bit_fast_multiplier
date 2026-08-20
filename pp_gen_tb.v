module pp_gen_tb;

//parameter N=32;
 logic [31:0] M;   
 logic neg;
 logic two;
 logic zero;

 logic  signed [32:0] pp;

 pp_gen #(.N(32)) dut (.M(M),.neg(neg),.two(two),.zero(zero),.pp(pp));

 initial begin
    M=32'd4;
    neg=1;
    two=0;
    zero=0;
    #5;

     M=32'd0;
    neg=1;
    two=0;
    zero=0;
    #5;

     M=32'd1;
    neg=1;
    two=1;
    zero=0;
    #5;

     M=32'd10;
    two=1;
    neg=1;
    zero=0;
    #5;

     M=32'd10;
    neg=1;
    two=1;
    zero=1;
    
    #50 $finish;


 end

 initial begin
    $monitor("%t:M=%d,neg=%b,two=%b,zero=%b,pp=%d",$time,M,neg,two,zero,pp);

 end



endmodule