`timescale 1ns/1ns

module xor4bit_tb;
	reg [3:0] a;
	reg [3:0] b;
	wire [3:0] axorb;

	xor4bit test(a,b,axorb);

	integer bitval;

	initial begin
		$dumpfile("xor4bit_tb.vcd");
		$dumpvars(0, xor4bit_tb);

		for(bitval = 0; bitval < 256; bitval = bitval + 1)begin
			{a,b} = bitval[7:0]; #10;
		end
	end
endmodule
