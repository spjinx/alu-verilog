`timescale 1ns/1ns

module alu_tb;
	reg [3:0] a;
	reg [3:0] b;
	reg c;
	reg [3:0] control;
	wire [3:0] x;
	wire [3:0] y;
	wire invalid;

	alu test (a, b, c, control, x, y, invalid);

	integer i;

	initial begin
		$dumpfile("alu.vcd");
		$dumpvars(0,alu_tb);

		for(i = 0; i < 8192; i = i + 1)begin
			#1;
			{a,b,c,control} = i[12:0]; #10;
		end
	end
endmodule
