`timescale 1ns/1ns

module not4bit_tb;
	reg [3:0] a;
	wire [3:0] nota;

	not4bit test(a, nota);

	integer bitval;

	initial begin
		$dumpfile("not4bit_tb.vcd");
		$dumpvars(0, not4bit_tb);

		for(bitval = 0; bitval < 16; bitval = bitval + 1)begin
			a = bitval[3:0]; #10;
		end
	end
endmodule
