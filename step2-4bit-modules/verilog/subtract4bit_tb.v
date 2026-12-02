`timescale 1ns/1ns

module subtract4bit_tb;
	reg [3:0] a;
	reg [3:0] b;
	reg bin;
	wire [3:0] diff;
	wire bout;

	wire b1, b2, b3;

	subtractor s1 (a[0],b[0], bin, diff[0], b1);
	subtractor s2 (a[1], b[1], b1, diff[1], b2);
	subtractor s3 (a[2], b[2], b2, diff[2], b3);
	subtractor s4 (a[3], b[3], b3, diff[3], bout);

	integer bitval;

	initial begin
		$dumpfile("subtract4bit_tb.vcd");
		$dumpvars(0,subtract4bit_tb);

		for (bitval = 0; bitval < 512; bitval = bitval + 1) begin
			{a, b, bin} = bitval[8:0]; #10;
		end
	end
endmodule
