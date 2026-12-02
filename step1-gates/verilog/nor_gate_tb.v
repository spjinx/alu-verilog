`timescale 1ns/1ns

module nor_gate_tb;
	reg a;
	reg b;
	wire x;

	nor_gate dut (a, b, x);

	initial begin
		$dumpfile("nor_gate_tb.vcd");
		$dumpvars(0, nor_gate_tb);

		a = 0; b = 0; #10;
		a = 0; b = 1; #10;
		a = 1; b = 0; #10;
		a = 1; b = 1; #10;
	end
endmodule
