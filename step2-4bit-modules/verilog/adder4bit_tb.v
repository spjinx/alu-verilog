`timescale 1ns/1ns

module adder4bit_tb;
	reg [3:0] a;
	reg [3:0] b;
	reg cin;
	wire [3:0] sum;
	wire cout;
	
	adder4bit test(a, b, cin, sum, cout);
	
	integer bitval;

	initial begin
		$dumpfile("adder4bit_tb.vcd");
		$dumpvars(0, adder4bit_tb);
		
		for (bitval = 0; bitval < 512; bitval = bitval + 1)begin
			{a, b, cin} = bitval[8:0]; #10;
		end

	end
endmodule
