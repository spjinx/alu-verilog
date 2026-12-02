`timescale 1ns/1ns

module multiplier_tb;
	reg [3:0] a;
	reg [3:0] b;
	wire [3:0] hi;
	wire [3:0] lo;
	reg [7:0] product;

	multiplier test (a,b,hi,lo);

	integer bitval;

	initial begin
		$dumpfile("multiplier_tb.vcd");
		$dumpvars(0,multiplier_tb);

		for (bitval = 0; bitval < 256; bitval = bitval + 1) begin
			{a,b} = bitval[7:0];
			product = {hi, lo}; #10;
		end
	end
endmodule
