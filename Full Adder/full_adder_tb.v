//Abstraction: Behavioral

module tb_top;
  reg a, b, Cin;
  wire sum, Cout;
  
  full_adder fa(a, b, Cin, sum, Cout);
  
  initial begin
    $monitor("At time %0t: a=%b b=%b, Cin=%b, sum=%b, carry=%b",$time, a,b,Cin,sum,Cout);
    a = 0; b = 0; Cin = 0; #10;
    a = 0; b = 0; Cin = 1; #10;
    a = 0; b = 1; Cin = 0; #10;
    a = 0; b = 1; Cin = 1; #10;
    a = 1; b = 0; Cin = 0; #10;
    a = 1; b = 0; Cin = 1; #10;
    a = 1; b = 1; Cin = 0; #10;
    a = 1; b = 1; Cin = 1; #10;
    $finish;
end
endmodule