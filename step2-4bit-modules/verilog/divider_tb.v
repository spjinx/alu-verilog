`timescale 1ns/1ns

module divider_tb;
	reg [3:0] a;
	reg [3:0] b;
	wire [3:0] quotient;
	wire [3:0] remainder;

	divider test(.a(a),.b(b),.quotient(quotient),.remainder(remainder));

	integer i;

	initial begin
		$dumpfile("divider_tb.vcd");
		$dumpvars(0,divider_tb);

		for(i = 0; i < 256; i = i + 1) begin
			{a, b} = i[7:0]; #10;
		end
	end
endmodule
