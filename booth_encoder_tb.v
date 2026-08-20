module tb;

 logic [2:0] booth_bits;
 logic neg;
 logic zero;
 logic two;
  
booth_encoder dut(.booth_bits(booth_bits),.neg(neg),.zero(zero),.two(two));

initial begin
    booth_bits=3'd0;
    #5 booth_bits=3'd1;
    #5 booth_bits=3'd2;
    #5 booth_bits=3'd3;
    #5 booth_bits=3'd4;
    #5 booth_bits=3'd5;
    #5 booth_bits=3'd6;
    #5 booth_bits=3'd7;

    #50 $finish;

end

initial begin 
    $monitor("%t:booth_bits=%b,neg=%b,zer0=%b,two=%b",$time,booth_bits,neg,zero,two);
end




endmodule