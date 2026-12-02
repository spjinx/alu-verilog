`timescale 1ns/1ns

module AND4bit_tb;
	reg [3:0] a;
	reg [3:0] b;
	wire [3:0] anb;

	AND4bit test(a,b,anb);

	integer bitval;

	initial begin
		$dumpfile("AND4bit_tb.vcd");
		$dumpvars(0, AND4bit_tb);

		for(bitval = 0; bitval < 256; bitval = bitval + 1)begin
			{a,b} = bitval[7:0]; #10;
		end
	end
endmodule
