`timescale 1ns/1ns

module shift2x4_tb;

	reg [3:0] a;
	reg [3:0] b;
	wire [3:0] x;
	wire [3:0] y;

	shift2x4 dut (a,b,x,y);
	
	integer bitval;
	initial begin
		$dumpfile("shift2x4_tb.vcd");
		$dumpvars(0, shift2x4_tb);

		for(bitval = 0; bitval < 256; bitval = bitval + 1) begin
			{a, b} = bitval[7:0]; #10;
		end
	end
endmodule
