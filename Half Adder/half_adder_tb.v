
module half_adder_tb;

reg a, b;
wire sum, carry;

// Instantiate the half adder
half_adder_gate uut (
    .a(a),
    .b(b),
    .sum(sum),
    .carry(carry)
);

initial begin
    $monitor("A=%b B=%b | Sum=%b Carry=%b", a, b, sum, carry);

    a=0; b=0;
    #10 a=0; b=1;
    #10 a=1; b=0;
    #10 a=1; b=1;

    #10 $finish;
end

endmodule
