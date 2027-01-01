module or_gate_tb;

reg x, y;
wire z;

or_gate uut(x, y, z);

initial begin
    $monitor("x=%b y=%b z=%b", x, y, z);

    x=0; y=0;
    #10 x=0; y=1;
    #10 x=1; y=0;
    #10 x=1; y=1;

    #10 
    $finish;
end

endmodule