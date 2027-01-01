//half adder is a combinational circuit which adds two bits and produces sum and carry as output

//gate wise analysis of half adder
module half_adder_gate(
input a, b, 
output sum, carry);

xor x1(sum, a, b);
//xor "name of gate"(output, input1, input2)
and a1(carry, a, b);
//sum is produced by XOR gate and carry is produced by AND gate

endmodule

//date flow modelling
module half_adder_data(
input a, b, 
output sum, carry);

assign sum = a ^ b;
assign carry = a & b;

endmodule

//behavioral modelling
module half_adder_behav(
input a, b, 
output reg sum, carry);

always @(*) begin
    sum = a ^ b;
    carry = a & b;
end

endmodule