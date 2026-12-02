`timescale 1ns/1ns

module xnor4bit_tb;
	reg [3:0] a;
	reg [3:0] b;
	wire [3:0] axnorb;

	xnor4bit test(a,b,axnorb);

	integer bitval;

	initial begin
		$dumpfile("xnor4bit_tb.vcd");
		$dumpvars(0, xnor4bit_tb);

		for(bitval = 0; bitval < 256; bitval = bitval + 1)begin
			{a,b} = bitval[7:0]; #10;
		end
	end
endmodule
