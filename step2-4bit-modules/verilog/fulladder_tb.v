`timescale 1ns/1ns

module fulladder_tb;
	reg a;
	reg b;
	reg cin;
	wire sum;
	wire cout;
	
	fulladder test(a, b, cin, sum, cout);
	
	integer bitval;

	initial begin
		$dumpfile("fulladder_tb.vcd");
		$dumpvars(0, fulladder_tb);
		
		for (bitval = 0; bitval < 8; bitval = bitval + 1)begin
			{a, b, cin} = bitval[2:0]; #10;
		end

	end
endmodule
