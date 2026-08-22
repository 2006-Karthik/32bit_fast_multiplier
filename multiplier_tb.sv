`timescale 1ns / 1ps

module multiplier_tb;

logic signed [31:0] A;
logic signed [31:0] B;
logic signed [63:0] product;

fast_multiplier_32bit dut (
    .A(A),
    .B(B),
    .product(product)
);

integer test_count  = 0;
integer error_count = 0;


// DUT VS reference model comparison
task check (input logic signed [31:0] a, input logic signed [31:0] b);
    logic signed [63:0] expected;
    begin
        A = a;
        B = b;
        #5; 

//        expected = A*B;
//        expected =64'$signed(A) * 64'$signed(B);
        expected = $signed({{32{A[31]}}, A}) * $signed({{32{B[31]}}, B});
        test_count = test_count + 1;

        if (product !== expected) begin
            $display("[ERROR @ %0t ps] Test #%0d Failed!", $time, test_count-1);
            $display("  Inputs:   A = %0d (0x%08h), B = %0d (0x%08h)", a, a, b, b);
            $display("  Expected: %0d (0x%016h)", expected, expected);
            $display("  Got:      %0d (0x%016h)\n", product, product);
            error_count = error_count + 1;
        end
    end
endtask

// Test generation
initial begin
  // direct testing

    $display("directed tests(corner cases)");

    check(32'd0, 32'd0);
    check(32'd1, 32'd0);
    check(32'd0, 32'd1);
    check(32'd1, -32'd1);
    check(-32'd1, 32'd6);
    check(-32'd4, -32'd4);

    check(32'h7FFF_FFFF, 32'h7FFF_FFFF); // Max Pos * Max Pos (2^31-1, 2^31-1)
    check(32'h8000_0000, 32'h8000_0000); // Max Neg * Max Neg (-2^31, -2^31)
    check(32'h7FFF_FFFF, 32'h8000_0000); // Max Pos * Max Neg
    check(32'h8000_0000, 32'h7FFF_FFFF); // Max Neg * Max Pos



 
    if (error_count == 0) begin
        $display("Tests passed");
    end else begin
        $display(" FAILURE: %0d test mismatches detected. \n", error_count);
    end



    $finish;
end



initial begin
    $dumpfile("multiplier.vcd");
    $dumpvars(0,multiplier_tb);
end

endmodule