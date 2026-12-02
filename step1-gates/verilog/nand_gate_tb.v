`timescale 1ns/1ns

module nand_gate_tb;
	reg a;
	reg b;
	wire x;

	nand_gate dut(a, b, x);

	initial begin
		$dumpfile("nand_gate_tb.vcd");
		$dumpvars(0, nand_gate_tb);

		a = 0; b = 0; #10;
		a = 0; b = 1; #10;
		a = 1; b = 0; #10;
		a = 1; b = 1; #10;
	end
endmodule
